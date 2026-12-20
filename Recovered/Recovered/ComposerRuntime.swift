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
        // The recovered iOS build owns the UI only. Model execution is provided by
        // the companion desktop application, so this action deliberately performs
        // no network request or credential use on the phone.
        lastResponse = ""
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
