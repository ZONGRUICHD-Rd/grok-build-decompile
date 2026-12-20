import SwiftUI
import WebKit

// Native transport only. All DOM, diff layout, colors and tokenization come from the IPA.
struct PierreHost: UIViewRepresentable {
    var patch: String? = nil
    @Environment(\.colorScheme) private var theme

    func makeCoordinator() -> Bridge { Bridge() }

    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.websiteDataStore = .nonPersistent()
        config.setURLSchemeHandler(context.coordinator, forURLScheme: "pierre")
        config.userContentController.add(context.coordinator, name: "iosBridge")
        let browser = WKWebView(frame: .zero, configuration: config)
        browser.navigationDelegate = context.coordinator
        context.coordinator.browser = browser
        context.coordinator.patchText = patch
        context.coordinator.theme = theme
        browser.load(URLRequest(url: URL(string: "pierre://app/pierre-shell.html")!))
        return browser
    }

    func updateUIView(_ browser: WKWebView, context: Context) {
        if context.coordinator.theme != theme {
            context.coordinator.theme = theme
            context.coordinator.configure()
        }
    }

    static func dismantleUIView(_ browser: WKWebView, coordinator: Bridge) {
        browser.stopLoading()
        browser.configuration.userContentController.removeScriptMessageHandler(forName: "iosBridge")
    }

    @MainActor
    final class Bridge: NSObject, WKURLSchemeHandler, WKNavigationDelegate, WKScriptMessageHandler {
        weak var browser: WKWebView?
        var theme: ColorScheme = .light
        var ready = false
        var patchText: String?

        func webView(_ webView: WKWebView, decidePolicyFor action: WKNavigationAction,
                     decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
            decisionHandler(action.request.url?.absoluteString == "pierre://app/pierre-shell.html" ? .allow : .cancel)
        }

        func webView(_ webView: WKWebView, start task: WKURLSchemeTask) {
            let mime = ["pierre-shell.html":"text/html", "pierre-bundle.js":"text/javascript",
                        "pierre-worker.js":"text/javascript", "pierre-bundle.css":"text/css"]
            guard let url = task.request.url, url.scheme == "pierre", url.host == "app",
                  let type = mime[url.lastPathComponent],
                  let file = Bundle.main.url(forResource: url.lastPathComponent, withExtension: "bin"),
                  let bytes = try? Data(contentsOf: file, options: .mappedIfSafe) else {
                task.didFailWithError(URLError(.fileDoesNotExist))
                return
            }
            task.didReceive(URLResponse(url: url, mimeType: type, expectedContentLength: bytes.count,
                                        textEncodingName: "utf-8"))
            task.didReceive(bytes)
            task.didFinish()
        }

        func webView(_ webView: WKWebView, stop task: WKURLSchemeTask) {}

        func userContentController(_ controller: WKUserContentController, didReceive message: WKScriptMessage) {
            guard message.frameInfo.isMainFrame, let event = message.body as? [String:Any] else { return }
            switch event["type"] as? String {
            case "ready": ready = true; configure()
            case "error": print("Pierre reported a rendering error")
            default: break
            }
        }

        func configure() {
            guard ready, let browser else { return }
            let document = URL.documentsDirectory.appending(path: "preview.patch")
            let patch = patchText ?? (try? String(contentsOf: document, encoding: .utf8)) ??
                "@@ -1,3 +1,3 @@\n struct ContentView {\n-    let count = 1\n+    let count = 2\n }"
            let lines = patch.components(separatedBy: "\n")
            guard let start = lines.firstIndex(where: { $0.hasPrefix("@@ ") }),
                  lines.filter({ $0.hasPrefix("diff --git ") }).count <= 1 else {
                print("Pierre expects a single-file unified diff")
                return
            }
            var name = lines[..<start].first(where: { $0.hasPrefix("+++ ") }).map { String($0.dropFirst(4)) } ?? "ContentView.swift"
            if name.hasPrefix("b/") { name.removeFirst(2) }
            let config: [String:Any] = ["fromPath":name, "toPath":name,
                "chunks":[["content":lines[start...].joined(separator:"\n")]],
                "theme":theme == .dark ? "dark" : "light"]
            browser.callAsyncJavaScript("window.iosBridge.reset(); window.iosBridge.onConfigure(config); return true;",
                arguments: ["config":config], in: nil, in: .page, completionHandler: { result in
                    if case .failure(let error) = result { print(error.localizedDescription) }
                })
        }
    }
}
