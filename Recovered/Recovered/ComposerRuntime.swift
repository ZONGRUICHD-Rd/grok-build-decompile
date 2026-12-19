import SwiftUI
import Foundation

@MainActor
final class ComposerRuntime: ObservableObject {
    static let shared = ComposerRuntime()
    @Published var text = "" { didSet { refreshQueries() } }
    @Published private(set) var slashQuery: String?
    @Published private(set) var mentionQuery: String?
    @Published private(set) var isSending = false
    @Published private(set) var lastResponse = ""
    let slashCommands = ["explain", "fix", "edit", "test", "review", "summarize"]
    let mentions = ["workspace", "files", "selection", "model"]

    private init() { refreshQueries() }

    func refreshQueries() {
        let line = text.split(separator: "\n", omittingEmptySubsequences: false).last.map(String.init) ?? ""
        slashQuery = line.hasPrefix("/") ? String(line.dropFirst()) : nil
        let words = line.split(separator: " ")
        mentionQuery = words.last.flatMap { $0.hasPrefix("@") ? String($0.dropFirst()) : nil }
    }

    func chooseSlash(_ command: String) {
        let lines = text.split(separator: "\n", omittingEmptySubsequences: false)
        guard !lines.isEmpty else { text = "/\(command) "; return }
        var line = String(lines[lines.count - 1])
        if let index = line.firstIndex(of: "/") { line = String(line[..<index]) + "/\(command) " }
        else { line += "/\(command) " }
        var result = lines.dropLast().map(String.init)
        result.append(line)
        text = result.joined(separator: "\n")
    }

    func chooseMention(_ mention: String) {
        let parts = text.split(separator: " ", omittingEmptySubsequences: false)
        guard !parts.isEmpty else { text = "@\(mention) "; return }
        var result = parts.dropLast().map(String.init)
        result.append("@\(mention) ")
        text = result.joined(separator: " ")
    }

    func send() {
        let prompt = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !prompt.isEmpty, !isSending else { return }
        text = ""
        isSending = true
        Task { await request(prompt) }
    }

    private func request(_ prompt: String) async {
        defer { isSending = false }
        guard let url = URL(string: APIConfiguration.shared.baseURL.trimmingCharacters(in: .whitespacesAndNewlines) + "/chat/completions") else {
            lastResponse = "Invalid API URL"
            return
        }
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        if !APIConfiguration.shared.apiKey.isEmpty { request.setValue("Bearer \(APIConfiguration.shared.apiKey)", forHTTPHeaderField: "Authorization") }
        request.httpBody = try? JSONSerialization.data(withJSONObject: ["model": APIConfiguration.shared.model, "messages": [["role": "user", "content": prompt]]])
        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            guard (response as? HTTPURLResponse)?.statusCode ?? 0 < 400 else { lastResponse = "API request failed"; return }
            let object = try JSONSerialization.jsonObject(with: data) as? [String: Any]
            lastResponse = ((object?["choices"] as? [[String: Any]])?.first?["message"] as? [String: Any])?["content"] as? String ?? String(data: data, encoding: .utf8) ?? ""
        } catch { lastResponse = error.localizedDescription }
    }
}

struct ComposerAssistOverlay: View {
    @ObservedObject private var runtime = ComposerRuntime.shared
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            if let query = runtime.slashQuery {
                suggestions(runtime.slashCommands.filter { query.isEmpty || $0.localizedCaseInsensitiveContains(query) }) { runtime.chooseSlash($0) }
            } else if let query = runtime.mentionQuery {
                suggestions(runtime.mentions.filter { query.isEmpty || $0.localizedCaseInsensitiveContains(query) }) { runtime.chooseMention($0) }
            }
            HStack {
                Spacer()
                Button { runtime.send() } label: { Image(systemName: "arrow.up.circle.fill").font(.title2) }
                    .disabled(runtime.text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty || runtime.isSending)
                    .accessibilityIdentifier("composer.sendButton")
            }
        }
        .padding(.horizontal, 8)
        .padding(.bottom, 6)
    }

    private func suggestions(_ values: [String], action: @escaping (String) -> Void) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            ForEach(values, id: \.self) { value in
                Button { action(value) } label: { Label(value, systemImage: "command") }
                    .buttonStyle(.plain).padding(.vertical, 6)
            }
        }.padding(8).background(.regularMaterial).clipShape(RoundedRectangle(cornerRadius: 10))
    }
}
