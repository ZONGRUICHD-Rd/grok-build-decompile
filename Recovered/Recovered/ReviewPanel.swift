import SwiftUI
import Combine
import CoreTransferable
import QuickLook
import QuickLookThumbnailing
import UniformTypeIdentifiers
import UIKit

@MainActor
struct ReviewPanel: View {
    let attachments: [LocalAttachment]

    @StateObject private var store: ReviewPanelAttachmentStore
    @State private var searchText = ""
    @State private var quickLookURL: URL?

    init(attachments: [LocalAttachment]) {
        self.attachments = attachments
        _store = StateObject(wrappedValue: ReviewPanelAttachmentStore(attachments: attachments))
    }

    var body: some View {
        NavigationStack {
            Group {
                if attachments.isEmpty {
                    emptyState
                } else {
                    fileList
                        .searchable(
                            text: $searchText,
                            placement: .navigationBarDrawer(displayMode: .automatic),
                            prompt: Text("Search files and changes")
                        )
                }
            }
            .background(Color("BgChrome").ignoresSafeArea())
            .navigationTitle("Review")
            .navigationDestination(for: ReviewPanelRoute.self) { route in
                destination(for: route)
            }
        }
        .tint(Color("TextAccent"))
        .quickLookPreview($quickLookURL)
        .task(id: attachments.map(\.id)) {
            store.synchronize(with: attachments)
        }
        .accessibilityIdentifier("reviewPanel.root")
    }

    private var emptyState: some View {
        ContentUnavailableView {
            Label("No Files to Review", systemImage: "doc.text.magnifyingglass")
        } description: {
            Text("Add an attachment in the composer to inspect its code and changes here.")
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .accessibilityIdentifier("reviewPanel.empty")
    }

    private var fileList: some View {
        let rows = filteredRows
        let summary = summaryValues

        return List {
            Section {
                ReviewPanelSummaryCard(
                    fileCount: attachments.count,
                    loadingCount: summary.loadingCount,
                    additions: summary.additions,
                    deletions: summary.deletions,
                    textCount: summary.textCount,
                    mediaCount: summary.mediaCount
                )
                .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 4, trailing: 16))
                .listRowBackground(Color.clear)
                .listRowSeparator(.hidden)
            }

            Section {
                ForEach(rows) { row in
                    NavigationLink(value: ReviewPanelRoute(id: row.id)) {
                        ReviewPanelFileRow(
                            attachment: row.attachment,
                            document: document(for: row.id),
                            matches: row.matches
                        )
                    }
                    .listRowBackground(Color("BgElevated"))
                    .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                        Button {
                            quickLookURL = row.attachment.url
                        } label: {
                            Label("Quick Look", systemImage: "eye")
                        }
                        .tint(Color("TextAccent"))
                    }
                    .accessibilityIdentifier("reviewPanel.file.\(row.attachment.id.uuidString)")
                }
            } header: {
                Text(searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? "Files" : "Matching Files")
                    .font(.custom("CursorGothic-Bold", size: 15, relativeTo: .headline))
                    .textCase(nil)
                    .foregroundStyle(.secondary)
            }
        }
        .listStyle(.insetGrouped)
        .listSectionSpacing(12)
        .scrollContentBackground(.hidden)
        .background(Color("BgChrome"))
        .overlay {
            if rows.isEmpty, !searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                ContentUnavailableView.search(text: searchText)
                    .accessibilityIdentifier("reviewPanel.search.empty")
            }
        }
    }

    private var filteredRows: [ReviewPanelFileRowModel] {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !query.isEmpty else {
            return attachments.map { ReviewPanelFileRowModel(attachment: $0, matches: []) }
        }

        return attachments.compactMap { attachment in
            let nameMatches = attachment.name.localizedCaseInsensitiveContains(query)
            let matches = document(for: attachment.id).searchMatches(query: query, limit: 3)
            guard nameMatches || !matches.isEmpty else { return nil }
            return ReviewPanelFileRowModel(attachment: attachment, matches: matches)
        }
    }

    private var summaryValues: ReviewPanelSummaryValues {
        var values = ReviewPanelSummaryValues()
        for attachment in attachments {
            switch document(for: attachment.id) {
            case .loading:
                values.loadingCount += 1
            case .text(let text):
                values.textCount += 1
                if let diff = text.diff {
                    values.additions += diff.additions
                    values.deletions += diff.deletions
                }
            case .media:
                values.mediaCount += 1
            case .binary, .oversized, .failure:
                break
            }
        }
        return values
    }

    private func document(for id: UUID) -> ReviewPanelDocument {
        store.documents[id] ?? .loading
    }

    @ViewBuilder
    private func destination(for route: ReviewPanelRoute) -> some View {
        if let attachment = attachments.first(where: { $0.id == route.id }) {
            ReviewPanelFileDetail(
                attachment: attachment,
                document: document(for: route.id),
                onQuickLook: { quickLookURL = attachment.url }
            )
            .id(attachment.id)
        } else {
            ContentUnavailableView {
                Label("File No Longer Available", systemImage: "doc.questionmark")
            } description: {
                Text("This attachment was removed before it could be reviewed.")
            }
        }
    }
}

private struct ReviewPanelRoute: Hashable {
    let id: UUID
}

private struct ReviewPanelSummaryValues {
    var loadingCount = 0
    var additions = 0
    var deletions = 0
    var textCount = 0
    var mediaCount = 0
}

private struct ReviewPanelFileRowModel: Identifiable {
    let attachment: LocalAttachment
    let matches: [ReviewPanelSearchMatch]
    var id: UUID { attachment.id }
}

@MainActor
private final class ReviewPanelAttachmentStore: ObservableObject {
    @Published private(set) var documents: [UUID: ReviewPanelDocument] = [:]

    private var tasks: [UUID: Task<Void, Never>] = [:]

    init(attachments: [LocalAttachment]) {
        synchronize(with: attachments)
    }

    func synchronize(with attachments: [LocalAttachment]) {
        let activeIDs = Set(attachments.map(\.id))

        let staleIDs = tasks.keys.filter { !activeIDs.contains($0) }
        for id in staleIDs {
            tasks[id]?.cancel()
            tasks[id] = nil
            documents[id] = nil
        }

        for attachment in attachments where documents[attachment.id] == nil {
            load(attachment)
        }
    }

    private func load(_ attachment: LocalAttachment) {
        documents[attachment.id] = .loading
        let id = attachment.id

        tasks[id] = Task { [weak self] in
            let loaded = await Task.detached(priority: .userInitiated) {
                ReviewPanelDocument.load(attachment)
            }.value

            guard !Task.isCancelled else { return }
            self?.documents[id] = loaded
            self?.tasks[id] = nil
        }
    }
}

private enum ReviewPanelDocument: Sendable {
    case loading
    case text(ReviewPanelTextDocument)
    case media(isImage: Bool, isMovie: Bool, byteCount: Int64)
    case binary(byteCount: Int64)
    case oversized(byteCount: Int64)
    case failure(String)

    private static let maximumTextBytes: Int64 = 4_000_000

    static func load(_ attachment: LocalAttachment) -> ReviewPanelDocument {
        do {
            let values = try attachment.url.resourceValues(forKeys: [.isRegularFileKey, .fileSizeKey])
            guard values.isRegularFile == true else {
                return .failure("This attachment is not a regular file.")
            }

            let byteCount = Int64(values.fileSize ?? 0)
            if attachment.isImage || attachment.isMovie {
                return .media(
                    isImage: attachment.isImage,
                    isMovie: attachment.isMovie,
                    byteCount: byteCount
                )
            }

            let declaredText = isDeclaredTextFile(attachment.url)
            if byteCount > maximumTextBytes {
                return declaredText ? .oversized(byteCount: byteCount) : .binary(byteCount: byteCount)
            }

            let data = try Data(contentsOf: attachment.url, options: .mappedIfSafe)
            if data.isEmpty {
                return .text(
                    ReviewPanelTextDocument(
                        text: "",
                        lines: [],
                        byteCount: byteCount,
                        diff: nil
                    )
                )
            }

            if let decoded = decodeText(data) {
                let normalized = normalize(decoded)
                if !declaredText, looksBinary(normalized) {
                    return .binary(byteCount: byteCount)
                }
                return makeTextDocument(normalized, byteCount: byteCount)
            }

            if declaredText,
               let latin = String(data: data, encoding: .isoLatin1),
               !looksBinary(latin) {
                return makeTextDocument(normalize(latin), byteCount: byteCount)
            }

            return .binary(byteCount: byteCount)
        } catch {
            return .failure(error.localizedDescription)
        }
    }

    private static func makeTextDocument(_ text: String, byteCount: Int64) -> ReviewPanelDocument {
        let lines = displayLines(from: text)
        let diff = ReviewPanelDiffParser.parse(text)
        return .text(
            ReviewPanelTextDocument(
                text: text,
                lines: lines,
                byteCount: byteCount,
                diff: diff
            )
        )
    }

    private static func displayLines(from text: String) -> [String] {
        guard !text.isEmpty else { return [] }
        var lines = text.components(separatedBy: "\n")
        if text.hasSuffix("\n"), lines.last == "" {
            lines.removeLast()
        }
        return lines
    }

    private static func normalize(_ text: String) -> String {
        var value = text
        if value.hasPrefix("\u{FEFF}") {
            value.removeFirst()
        }
        return value
            .replacingOccurrences(of: "\r\n", with: "\n")
            .replacingOccurrences(of: "\r", with: "\n")
    }

    private static func decodeText(_ data: Data) -> String? {
        if data.prefix(2).elementsEqual([0xFF, 0xFE]),
           let value = String(data: data.dropFirst(2), encoding: .utf16LittleEndian) {
            return value
        }
        if data.prefix(2).elementsEqual([0xFE, 0xFF]),
           let value = String(data: data.dropFirst(2), encoding: .utf16BigEndian) {
            return value
        }
        if data.contains(where: { $0 == 0 }) {
            return nil
        }
        return String(data: data, encoding: .utf8)
    }

    private static func looksBinary(_ text: String) -> Bool {
        let sample = text.unicodeScalars.prefix(4_096)
        guard !sample.isEmpty else { return false }
        let controls = sample.filter { scalar in
            scalar.value < 0x20 && scalar.value != 0x09 && scalar.value != 0x0A && scalar.value != 0x0D
        }.count
        return controls > max(1, sample.count / 100)
    }

    private static func isDeclaredTextFile(_ url: URL) -> Bool {
        let extensionName = url.pathExtension.lowercased()
        let textExtensions: Set<String> = [
            "txt", "md", "markdown", "rst", "swift", "m", "mm", "h", "hpp", "c", "cc",
            "cpp", "cs", "java", "kt", "kts", "go", "rs", "py", "rb", "php", "js", "jsx",
            "ts", "tsx", "json", "jsonl", "yaml", "yml", "toml", "xml", "plist", "html",
            "htm", "css", "scss", "less", "sh", "bash", "zsh", "fish", "ps1", "bat", "cmd",
            "sql", "graphql", "gql", "proto", "ini", "cfg", "conf", "csv", "tsv", "diff",
            "patch", "log", "tex", "lua", "dart", "r", "scala", "ex", "exs", "erl", "hs",
            "zig", "vue", "svelte", "astro"
        ]
        if textExtensions.contains(extensionName) {
            return true
        }

        let lowerName = url.lastPathComponent.lowercased()
        if ["dockerfile", "makefile", "readme", "license", ".gitignore", ".env"].contains(lowerName) {
            return true
        }

        guard let type = UTType(filenameExtension: extensionName) else { return false }
        return type.conforms(to: .text)
            || type.conforms(to: .sourceCode)
            || type.conforms(to: .json)
            || type.conforms(to: .xml)
            || type.conforms(to: .yaml)
            || type.conforms(to: .propertyList)
    }
}

private struct ReviewPanelTextDocument: Sendable {
    let text: String
    let lines: [String]
    let byteCount: Int64
    let diff: ReviewPanelParsedDiff?

    func searchMatches(query: String, limit: Int) -> [ReviewPanelSearchMatch] {
        guard limit > 0 else { return [] }

        if let diff {
            var matches: [ReviewPanelSearchMatch] = []
            for line in diff.lines {
                guard [.addition, .deletion, .context, .hunk].contains(line.kind),
                      line.text.localizedCaseInsensitiveContains(query) else {
                    continue
                }
                matches.append(
                    ReviewPanelSearchMatch(
                        id: line.id,
                        lineNumber: line.newLine ?? line.oldLine,
                        text: line.text,
                        kind: line.kind
                    )
                )
                if matches.count == limit { break }
            }
            return matches
        }

        var matches: [ReviewPanelSearchMatch] = []
        for (index, line) in lines.enumerated()
        where line.localizedCaseInsensitiveContains(query) {
            matches.append(
                ReviewPanelSearchMatch(
                    id: index,
                    lineNumber: index + 1,
                    text: line,
                    kind: nil
                )
            )
            if matches.count == limit { break }
        }
        return matches
    }
}

private struct ReviewPanelSearchMatch: Identifiable {
    let id: Int
    let lineNumber: Int?
    let text: String
    let kind: ReviewPanelDiffLine.Kind?

    var displayText: String {
        let collapsed = text.replacingOccurrences(of: "\t", with: "  ")
        return collapsed.trimmingCharacters(in: .whitespaces)
    }

    var marker: String {
        switch kind {
        case .addition: return "+"
        case .deletion: return "−"
        case .hunk: return "@"
        default: return lineNumber.map { "\($0)" } ?? "•"
        }
    }

    var markerColor: Color {
        switch kind {
        case .addition: return Color("TextGreen")
        case .deletion: return Color("TextRed")
        case .hunk: return Color("TextAccent")
        default: return Color("TextTertiary")
        }
    }
}

private struct ReviewPanelParsedDiff: Sendable {
    let lines: [ReviewPanelDiffLine]
    let additions: Int
    let deletions: Int
    let hunkCount: Int
    let pierreCompatible: Bool
}

private struct ReviewPanelDiffLine: Sendable, Identifiable {
    enum Kind: Sendable, Equatable {
        case metadata
        case fileHeader
        case hunk
        case context
        case addition
        case deletion
    }

    let id: Int
    let kind: Kind
    let text: String
    let oldLine: Int?
    let newLine: Int?

    var prefix: String {
        switch kind {
        case .addition: return "+"
        case .deletion: return "−"
        case .context: return " "
        case .hunk: return "@"
        case .metadata, .fileHeader: return " "
        }
    }
}

private enum ReviewPanelDiffParser {
    private struct HunkHeader {
        let oldStart: Int
        let oldCount: Int
        let newStart: Int
        let newCount: Int
    }

    static func parse(_ text: String) -> ReviewPanelParsedDiff? {
        var rawLines = text.components(separatedBy: "\n")
        if text.hasSuffix("\n"), rawLines.last == "" {
            rawLines.removeLast()
        }

        guard rawLines.contains(where: { $0.hasPrefix("@@ ") }) else { return nil }

        let pattern = #"^@@ -(\d+)(?:,(\d+))? \+(\d+)(?:,(\d+))? @@"#
        guard let expression = try? NSRegularExpression(pattern: pattern) else { return nil }

        var parsedLines: [ReviewPanelDiffLine] = []
        var additions = 0
        var deletions = 0
        var hunkCount = 0
        var inHunk = false
        var oldRemaining = 0
        var newRemaining = 0
        var oldNumber = 0
        var newNumber = 0

        for (index, rawLine) in rawLines.enumerated() {
            if inHunk, oldRemaining <= 0, newRemaining <= 0 {
                inHunk = false
            }

            if rawLine.hasPrefix("@@ "),
               let header = hunkHeader(in: rawLine, expression: expression) {
                inHunk = true
                oldRemaining = header.oldCount
                newRemaining = header.newCount
                oldNumber = header.oldStart
                newNumber = header.newStart
                hunkCount += 1
                parsedLines.append(
                    ReviewPanelDiffLine(
                        id: index,
                        kind: .hunk,
                        text: rawLine,
                        oldLine: nil,
                        newLine: nil
                    )
                )
                continue
            }

            if !inHunk {
                let isFileHeader = rawLine.hasPrefix("diff --git ")
                    || rawLine.hasPrefix("--- ")
                    || rawLine.hasPrefix("+++ ")
                    || rawLine.hasPrefix("index ")
                    || rawLine.hasPrefix("new file mode ")
                    || rawLine.hasPrefix("deleted file mode ")
                    || rawLine.hasPrefix("rename from ")
                    || rawLine.hasPrefix("rename to ")
                parsedLines.append(
                    ReviewPanelDiffLine(
                        id: index,
                        kind: isFileHeader ? .fileHeader : .metadata,
                        text: rawLine,
                        oldLine: nil,
                        newLine: nil
                    )
                )
                continue
            }

            if rawLine.hasPrefix("+") {
                parsedLines.append(
                    ReviewPanelDiffLine(
                        id: index,
                        kind: .addition,
                        text: String(rawLine.dropFirst()),
                        oldLine: nil,
                        newLine: newNumber
                    )
                )
                additions += 1
                newNumber += 1
                newRemaining = max(0, newRemaining - 1)
            } else if rawLine.hasPrefix("-") {
                parsedLines.append(
                    ReviewPanelDiffLine(
                        id: index,
                        kind: .deletion,
                        text: String(rawLine.dropFirst()),
                        oldLine: oldNumber,
                        newLine: nil
                    )
                )
                deletions += 1
                oldNumber += 1
                oldRemaining = max(0, oldRemaining - 1)
            } else if rawLine.hasPrefix(" ") || rawLine.isEmpty {
                parsedLines.append(
                    ReviewPanelDiffLine(
                        id: index,
                        kind: .context,
                        text: rawLine.hasPrefix(" ") ? String(rawLine.dropFirst()) : "",
                        oldLine: oldNumber,
                        newLine: newNumber
                    )
                )
                oldNumber += 1
                newNumber += 1
                oldRemaining = max(0, oldRemaining - 1)
                newRemaining = max(0, newRemaining - 1)
            } else if rawLine.hasPrefix("\\ No newline at end of file") {
                parsedLines.append(
                    ReviewPanelDiffLine(
                        id: index,
                        kind: .metadata,
                        text: rawLine,
                        oldLine: nil,
                        newLine: nil
                    )
                )
            } else {
                parsedLines.append(
                    ReviewPanelDiffLine(
                        id: index,
                        kind: .metadata,
                        text: rawLine,
                        oldLine: nil,
                        newLine: nil
                    )
                )
                inHunk = false
            }
        }

        guard hunkCount > 0 else { return nil }

        let gitDiffCount = rawLines.filter { $0.hasPrefix("diff --git ") }.count
        let pierreCompatible = gitDiffCount <= 1
            && rawLines.contains(where: { $0.hasPrefix("@@ ") })

        return ReviewPanelParsedDiff(
            lines: parsedLines,
            additions: additions,
            deletions: deletions,
            hunkCount: hunkCount,
            pierreCompatible: pierreCompatible
        )
    }

    private static func hunkHeader(
        in line: String,
        expression: NSRegularExpression
    ) -> HunkHeader? {
        let fullRange = NSRange(line.startIndex..<line.endIndex, in: line)
        guard let match = expression.firstMatch(in: line, range: fullRange),
              let oldStart = capture(1, in: line, match: match),
              let newStart = capture(3, in: line, match: match) else {
            return nil
        }

        return HunkHeader(
            oldStart: oldStart,
            oldCount: capture(2, in: line, match: match) ?? 1,
            newStart: newStart,
            newCount: capture(4, in: line, match: match) ?? 1
        )
    }

    private static func capture(
        _ index: Int,
        in line: String,
        match: NSTextCheckingResult
    ) -> Int? {
        let range = match.range(at: index)
        guard range.location != NSNotFound,
              let swiftRange = Range(range, in: line) else {
            return nil
        }
        return Int(line[swiftRange])
    }
}

private enum ReviewPanelVisuals {
    static func iconName(for attachment: LocalAttachment, document: ReviewPanelDocument) -> String {
        switch document {
        case .text(let text):
            return text.diff == nil
                ? "chevron.left.forwardslash.chevron.right"
                : "plus.forwardslash.minus"
        case .media(let isImage, let isMovie, _):
            if isMovie { return "film" }
            return isImage ? "photo" : "play.rectangle"
        case .binary:
            return "doc.zipper"
        case .oversized:
            return "doc.text.magnifyingglass"
        case .failure:
            return "exclamationmark.triangle"
        case .loading:
            return attachment.isMovie ? "film" : attachment.isImage ? "photo" : "doc.text"
        }
    }

    static func kindLabel(for attachment: LocalAttachment, document: ReviewPanelDocument) -> String {
        switch document {
        case .loading:
            return "Reading file"
        case .text(let text):
            return text.diff == nil ? "Text file" : "Unified diff"
        case .media(let isImage, let isMovie, _):
            if isMovie { return "Video" }
            return isImage ? "Image" : "Media"
        case .binary:
            return "Binary file"
        case .oversized:
            return "Large text file"
        case .failure:
            return "Unavailable"
        }
    }

    static func metadata(for attachment: LocalAttachment, document: ReviewPanelDocument) -> String {
        let kind = kindLabel(for: attachment, document: document)
        switch document {
        case .loading:
            return kind
        case .text(let text):
            let lineLabel = text.lines.count == 1 ? "1 line" : "\(text.lines.count) lines"
            return "\(kind) · \(formatBytes(text.byteCount)) · \(lineLabel)"
        case .media(_, _, let byteCount), .binary(let byteCount), .oversized(let byteCount):
            return "\(kind) · \(formatBytes(byteCount))"
        case .failure(let message):
            return message
        }
    }

    static func formatBytes(_ count: Int64) -> String {
        ByteCountFormatter.string(fromByteCount: count, countStyle: .file)
    }
}

private struct ReviewPanelSummaryCard: View {
    let fileCount: Int
    let loadingCount: Int
    let additions: Int
    let deletions: Int
    let textCount: Int
    let mediaCount: Int

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .top, spacing: 12) {
                Image(systemName: "doc.text.magnifyingglass")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(Color("IconAccent"))
                    .frame(width: 38, height: 38)
                    .background(Color("BgAccent"), in: RoundedRectangle(cornerRadius: 11))
                    .accessibilityHidden(true)

                VStack(alignment: .leading, spacing: 3) {
                    Text("Local Review")
                        .font(.custom("CursorGothic-Bold", size: 17, relativeTo: .headline))
                    Text("Inspect attachments and changes without leaving this device.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }

            if loadingCount > 0 {
                HStack(spacing: 8) {
                    ProgressView()
                        .controlSize(.small)
                    Text(loadingCount == 1 ? "Reading 1 local file…" : "Reading \(loadingCount) local files…")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            } else {
                ViewThatFits(in: .horizontal) {
                    HStack(spacing: 8) { statistics }
                    VStack(alignment: .leading, spacing: 6) { statistics }
                }
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color("BgElevated"), in: RoundedRectangle(cornerRadius: 20))
        .overlay {
            RoundedRectangle(cornerRadius: 20)
                .strokeBorder(Color("BorderSecondary"), lineWidth: 0.5)
        }
        .accessibilityElement(children: .combine)
    }

    @ViewBuilder
    private var statistics: some View {
        ReviewPanelStatPill(
            text: fileCount == 1 ? "1 file" : "\(fileCount) files",
            symbol: "doc.on.doc",
            foreground: Color("TextAccent"),
            background: Color("BgAccent")
        )

        if additions > 0 {
            ReviewPanelStatPill(
                text: "+\(additions)",
                symbol: "plus",
                foreground: Color("TextGreen"),
                background: Color("BgGreen")
            )
        }

        if deletions > 0 {
            ReviewPanelStatPill(
                text: "−\(deletions)",
                symbol: "minus",
                foreground: Color("TextRed"),
                background: Color("BgRed")
            )
        }

        if additions == 0, deletions == 0, textCount > 0 {
            ReviewPanelStatPill(
                text: textCount == 1 ? "1 text file" : "\(textCount) text files",
                symbol: "text.alignleft",
                foreground: Color("TextAccent"),
                background: Color("BgAccent")
            )
        }

        if mediaCount > 0 {
            ReviewPanelStatPill(
                text: mediaCount == 1 ? "1 media file" : "\(mediaCount) media files",
                symbol: "photo.on.rectangle",
                foreground: Color("TextTertiary"),
                background: Color("BgTertiary")
            )
        }
    }
}

private struct ReviewPanelStatPill: View {
    let text: String
    let symbol: String
    let foreground: Color
    let background: Color

    var body: some View {
        Label(text, systemImage: symbol)
            .font(.caption.weight(.semibold))
            .monospacedDigit()
            .foregroundStyle(foreground)
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(background, in: Capsule())
    }
}

private struct ReviewPanelFileRow: View {
    let attachment: LocalAttachment
    let document: ReviewPanelDocument
    let matches: [ReviewPanelSearchMatch]

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            ReviewPanelIconTile(
                symbol: ReviewPanelVisuals.iconName(for: attachment, document: document),
                foreground: iconForeground,
                background: iconBackground,
                size: 42
            )

            VStack(alignment: .leading, spacing: 5) {
                Text(attachment.name)
                    .font(.custom("CursorGothic-Regular", size: 17, relativeTo: .body))
                    .foregroundStyle(.primary)
                    .lineLimit(2)

                Text(ReviewPanelVisuals.metadata(for: attachment, document: document))
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)

                diffBadges

                if !matches.isEmpty {
                    VStack(alignment: .leading, spacing: 3) {
                        ForEach(matches) { match in
                            HStack(spacing: 6) {
                                Text(match.marker)
                                    .foregroundStyle(match.markerColor)
                                    .frame(minWidth: 18, alignment: .trailing)
                                Text(match.displayText.isEmpty ? "Blank line" : match.displayText)
                                    .foregroundStyle(.secondary)
                                    .lineLimit(1)
                            }
                            .font(.system(.caption, design: .monospaced))
                        }
                    }
                    .padding(.horizontal, 8)
                    .padding(.vertical, 6)
                    .background(Color("BgTertiary"), in: RoundedRectangle(cornerRadius: 8))
                    .padding(.top, 2)
                }
            }

            Spacer(minLength: 0)
        }
        .padding(.vertical, 4)
    }

    @ViewBuilder
    private var diffBadges: some View {
        if case .text(let text) = document, let diff = text.diff, diff.additions + diff.deletions > 0 {
            HStack(spacing: 8) {
                if diff.additions > 0 {
                    Text("+\(diff.additions)")
                        .foregroundStyle(Color("TextGreen"))
                }
                if diff.deletions > 0 {
                    Text("−\(diff.deletions)")
                        .foregroundStyle(Color("TextRed"))
                }
                Text("\(diff.hunkCount) \(diff.hunkCount == 1 ? "hunk" : "hunks")")
                    .foregroundStyle(.secondary)
            }
            .font(.caption.monospacedDigit())
        }
    }

    private var iconForeground: Color {
        switch document {
        case .failure: return Color("TextRed")
        case .binary, .oversized: return Color("IconSecondary")
        default: return Color("IconAccent")
        }
    }

    private var iconBackground: Color {
        switch document {
        case .failure: return Color("BgRed")
        case .binary, .oversized: return Color("BgTertiary")
        default: return Color("BgAccent")
        }
    }
}

private struct ReviewPanelIconTile: View {
    let symbol: String
    let foreground: Color
    let background: Color
    let size: CGFloat

    var body: some View {
        Image(systemName: symbol)
            .font(.system(size: size * 0.4, weight: .semibold))
            .foregroundStyle(foreground)
            .frame(width: size, height: size)
            .background(background, in: RoundedRectangle(cornerRadius: size * 0.28))
            .accessibilityHidden(true)
    }
}

private struct ReviewPanelFileDetail: View {
    let attachment: LocalAttachment
    let document: ReviewPanelDocument
    let onQuickLook: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            ReviewPanelFileHeader(attachment: attachment, document: document)
                .padding(.horizontal, 16)
                .padding(.top, 12)
                .padding(.bottom, 14)

            Divider()
                .overlay(Color("BorderSecondary"))

            content
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .background(Color("BgChrome"))
        .navigationTitle(attachment.name)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItemGroup(placement: .topBarTrailing) {
                Button(action: onQuickLook) {
                    Image(systemName: "eye")
                }
                .accessibilityLabel("Open in Quick Look")
                .accessibilityIdentifier("reviewPanel.quickLook")

                ShareLink(
                    item: ReviewPanelSharedFile(url: attachment.url),
                    preview: SharePreview(
                        attachment.name,
                        image: Image(systemName: ReviewPanelVisuals.iconName(for: attachment, document: document))
                    )
                ) {
                    Image(systemName: "square.and.arrow.up")
                }
                .accessibilityLabel("Share \(attachment.name)")
                .accessibilityIdentifier("reviewPanel.share")
            }
        }
        .accessibilityIdentifier("reviewPanel.detail")
    }

    @ViewBuilder
    private var content: some View {
        switch document {
        case .loading:
            ReviewPanelLoadingState()
        case .text(let text):
            if text.lines.isEmpty {
                ReviewPanelMessageState(
                    title: "Empty File",
                    systemImage: "doc",
                    message: "This file has no text content to review.",
                    actionTitle: "Open in Quick Look",
                    action: onQuickLook
                )
            } else {
                ReviewPanelTextContent(
                    attachment: attachment,
                    document: text,
                    onQuickLook: onQuickLook
                )
            }
        case .media(let isImage, let isMovie, let byteCount):
            ReviewPanelQuickLookContent(
                attachment: attachment,
                title: isMovie ? "Video File" : isImage ? "Image File" : "Media File",
                message: "\(ReviewPanelVisuals.formatBytes(byteCount)) · Open the original local file in Quick Look.",
                fallbackSymbol: isMovie ? "film" : isImage ? "photo" : "play.rectangle",
                onQuickLook: onQuickLook
            )
        case .binary(let byteCount):
            ReviewPanelQuickLookContent(
                attachment: attachment,
                title: "No Text to Review",
                message: "This is a \(ReviewPanelVisuals.formatBytes(byteCount)) binary file. Quick Look can display supported formats.",
                fallbackSymbol: "doc.zipper",
                onQuickLook: onQuickLook
            )
        case .oversized(let byteCount):
            ReviewPanelMessageState(
                title: "File Too Large to Review",
                systemImage: "doc.text.magnifyingglass",
                message: "This \(ReviewPanelVisuals.formatBytes(byteCount)) text file exceeds the 4 MB local review limit. Open it in Quick Look to inspect the original file.",
                actionTitle: "Open in Quick Look",
                action: onQuickLook
            )
        case .failure(let message):
            ReviewPanelMessageState(
                title: "Unable to Read File",
                systemImage: "exclamationmark.triangle",
                message: message,
                actionTitle: "Try Quick Look",
                action: onQuickLook
            )
        }
    }
}

private struct ReviewPanelFileHeader: View {
    let attachment: LocalAttachment
    let document: ReviewPanelDocument

    var body: some View {
        HStack(alignment: .center, spacing: 14) {
            ReviewPanelIconTile(
                symbol: ReviewPanelVisuals.iconName(for: attachment, document: document),
                foreground: Color("IconAccent"),
                background: Color("BgAccent"),
                size: 50
            )

            VStack(alignment: .leading, spacing: 4) {
                Text(attachment.name)
                    .font(.custom("CursorGothic-Bold", size: 17, relativeTo: .headline))
                    .lineLimit(2)

                Text(ReviewPanelVisuals.metadata(for: attachment, document: document))
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)

                diffStatistics
            }

            Spacer(minLength: 0)
        }
        .padding(14)
        .background(Color("BgElevated"), in: RoundedRectangle(cornerRadius: 18))
        .overlay {
            RoundedRectangle(cornerRadius: 18)
                .strokeBorder(Color("BorderSecondary"), lineWidth: 0.5)
        }
    }

    @ViewBuilder
    private var diffStatistics: some View {
        if case .text(let text) = document, let diff = text.diff, diff.additions + diff.deletions > 0 {
            HStack(spacing: 8) {
                if diff.additions > 0 {
                    ReviewPanelStatPill(
                        text: "+\(diff.additions)",
                        symbol: "plus",
                        foreground: Color("TextGreen"),
                        background: Color("BgGreen")
                    )
                }
                if diff.deletions > 0 {
                    ReviewPanelStatPill(
                        text: "−\(diff.deletions)",
                        symbol: "minus",
                        foreground: Color("TextRed"),
                        background: Color("BgRed")
                    )
                }
            }
            .padding(.top, 2)
        }
    }
}

private struct ReviewPanelLoadingState: View {
    var body: some View {
        VStack(spacing: 12) {
            ProgressView()
            Text("Reading local file…")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

private struct ReviewPanelMessageState: View {
    let title: String
    let systemImage: String
    let message: String
    let actionTitle: String
    let action: () -> Void

    var body: some View {
        ScrollView {
            ContentUnavailableView {
                Label(title, systemImage: systemImage)
            } description: {
                Text(message)
            } actions: {
                Button(actionTitle, action: action)
                    .buttonStyle(.bordered)
            }
            .frame(maxWidth: .infinity, minHeight: 360)
            .padding(.horizontal, 20)
        }
    }
}

private struct ReviewPanelQuickLookContent: View {
    let attachment: LocalAttachment
    let title: String
    let message: String
    let fallbackSymbol: String
    let onQuickLook: () -> Void

    @Environment(\.displayScale) private var displayScale
    @State private var thumbnail: UIImage?
    @State private var thumbnailFailed = false

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                Button(action: onQuickLook) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 22)
                            .fill(Color("BgElevated"))

                        if let thumbnail {
                            Image(uiImage: thumbnail)
                                .resizable()
                                .scaledToFit()
                                .clipShape(RoundedRectangle(cornerRadius: 18))
                                .padding(4)
                        } else if thumbnailFailed {
                            Image(systemName: fallbackSymbol)
                                .font(.system(size: 46, weight: .medium))
                                .foregroundStyle(Color("IconTertiary"))
                        } else {
                            ProgressView()
                        }

                        if attachment.isMovie || attachment.isImage {
                            Image(systemName: attachment.isMovie ? "play.circle.fill" : "eye.circle.fill")
                                .font(.system(size: 46, weight: .semibold))
                                .symbolRenderingMode(.palette)
                                .foregroundStyle(.white, .black.opacity(0.55))
                                .shadow(color: .black.opacity(0.25), radius: 8, y: 2)
                                .opacity(thumbnail == nil ? 0 : 1)
                        }
                    }
                    .frame(maxWidth: 560)
                    .frame(minHeight: 220, maxHeight: 360)
                    .overlay {
                        RoundedRectangle(cornerRadius: 22)
                            .strokeBorder(Color("BorderSecondary"), lineWidth: 0.5)
                    }
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Open \(attachment.name) in Quick Look")

                VStack(spacing: 6) {
                    Text(title)
                        .font(.custom("CursorGothic-Bold", size: 17, relativeTo: .headline))
                    Text(message)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                }

                Button("Open in Quick Look", action: onQuickLook)
                    .buttonStyle(.bordered)
            }
            .frame(maxWidth: .infinity)
            .padding(20)
        }
        .task(id: attachment.id) {
            generateThumbnail()
        }
    }

    private func generateThumbnail() {
        thumbnail = nil
        thumbnailFailed = false
        let request = QLThumbnailGenerator.Request(
            fileAt: attachment.url,
            size: CGSize(width: 720, height: 540),
            scale: max(displayScale, 2),
            representationTypes: .all
        )
        QLThumbnailGenerator.shared.generateBestRepresentation(for: request) { result, _ in
            Task { @MainActor in
                thumbnail = result?.uiImage
                thumbnailFailed = result == nil
            }
        }
    }
}

private struct ReviewPanelTextContent: View {
    enum Mode: Hashable {
        case rendered
        case changes
        case source
    }

    let attachment: LocalAttachment
    let document: ReviewPanelTextDocument
    let onQuickLook: () -> Void

    @State private var mode: Mode

    init(
        attachment: LocalAttachment,
        document: ReviewPanelTextDocument,
        onQuickLook: @escaping () -> Void
    ) {
        self.attachment = attachment
        self.document = document
        self.onQuickLook = onQuickLook

        let initialMode: Mode
        if document.diff?.pierreCompatible == true {
            initialMode = .rendered
        } else if document.diff != nil {
            initialMode = .changes
        } else {
            initialMode = .source
        }
        _mode = State(initialValue: initialMode)
    }

    private var availableModes: [Mode] {
        guard let diff = document.diff else { return [.source] }
        return diff.pierreCompatible ? [.rendered, .changes, .source] : [.changes, .source]
    }

    var body: some View {
        VStack(spacing: 0) {
            if availableModes.count > 1 {
                Picker("Review view", selection: $mode) {
                    ForEach(availableModes, id: \.self) { item in
                        Text(label(for: item)).tag(item)
                    }
                }
                .pickerStyle(.segmented)
                .labelsHidden()
                .padding(.horizontal, 16)
                .padding(.vertical, 10)
                .background(Color("BgElevated"))
                .accessibilityIdentifier("reviewPanel.modePicker")

                Divider()
                    .overlay(Color("BorderSecondary"))
            }

            switch mode {
            case .rendered:
                if let diff = document.diff {
                    ReviewPanelRenderedDiffView(
                        attachment: attachment,
                        document: document,
                        diff: diff
                    )
                } else {
                    sourceView
                }
            case .changes:
                if let diff = document.diff {
                    ReviewPanelNativeDiffView(diff: diff)
                } else {
                    sourceView
                }
            case .source:
                sourceView
            }
        }
    }

    private var sourceView: some View {
        ReviewPanelSourceViewer(lines: document.lines)
            .accessibilityIdentifier("reviewPanel.sourceViewer")
    }

    private func label(for mode: Mode) -> String {
        switch mode {
        case .rendered: return "Rendered"
        case .changes: return "Changes"
        case .source: return "Source"
        }
    }
}

private struct ReviewPanelRenderedDiffView: View {
    enum State: Equatable {
        case preparing
        case ready
        case failed(String)
    }

    let attachment: LocalAttachment
    let document: ReviewPanelTextDocument
    let diff: ReviewPanelParsedDiff

    @State private var state: State = .preparing

    var body: some View {
        Group {
            switch state {
            case .preparing:
                ReviewPanelLoadingState()
            case .ready:
                VStack(spacing: 0) {
                    HStack(spacing: 6) {
                        Image(systemName: "doc.text")
                        Text("Using the attached single-file patch")
                        Spacer(minLength: 0)
                    }
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(Color("BgElevated"))

                    Divider()
                        .overlay(Color("BorderSecondary"))

                    PierreHost()
                        .accessibilityIdentifier("reviewPanel.pierreHost")
                }
            case .failed:
                VStack(spacing: 0) {
                    HStack(spacing: 8) {
                        Image(systemName: "info.circle")
                        Text("Rendered preview unavailable. Showing the unified diff.")
                        Spacer(minLength: 0)
                    }
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(Color("BgTertiary"))

                    ReviewPanelNativeDiffView(diff: diff)
                }
            }
        }
        .task(id: attachment.id) {
            await preparePatch()
        }
    }

    @MainActor
    private func preparePatch() async {
        guard diff.pierreCompatible else {
            state = .failed("This patch is not supported by Pierre.")
            return
        }

        state = .preparing
        do {
            let destination = URL.documentsDirectory.appending(path: "preview.patch")
            try FileManager.default.createDirectory(
                at: URL.documentsDirectory,
                withIntermediateDirectories: true
            )
            try Data(document.text.utf8).write(to: destination, options: .atomic)
            guard !Task.isCancelled else { return }
            state = .ready
        } catch {
            guard !Task.isCancelled else { return }
            state = .failed(error.localizedDescription)
        }
    }
}

private struct ReviewPanelSourceViewer: View {
    let lines: [String]

    var body: some View {
        GeometryReader { geometry in
            ScrollView([.horizontal, .vertical]) {
                LazyVStack(alignment: .leading, spacing: 0) {
                    ForEach(Array(lines.enumerated()), id: \.offset) { index, line in
                        ReviewPanelSourceRow(
                            number: index + 1,
                            text: line,
                            minimumWidth: geometry.size.width
                        )
                    }
                }
                .padding(.vertical, 6)
            }
        }
        .background(Color("BgElevated"))
        .textSelection(.enabled)
    }
}

private struct ReviewPanelSourceRow: View {
    let number: Int
    let text: String
    let minimumWidth: CGFloat

    @ScaledMetric(relativeTo: .footnote) private var gutterWidth: CGFloat = 44

    var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: 12) {
            Text("\(number)")
                .font(.system(.caption, design: .monospaced))
                .monospacedDigit()
                .foregroundStyle(Color("TextTertiary"))
                .frame(width: gutterWidth, alignment: .trailing)

            Text(text.isEmpty ? " " : text)
                .font(.system(.footnote, design: .monospaced))
                .foregroundStyle(Color("TextPrimary"))
                .fixedSize(horizontal: true, vertical: false)
        }
        .padding(.vertical, 1)
        .padding(.trailing, 18)
        .frame(minWidth: minimumWidth, alignment: .leading)
    }
}

private struct ReviewPanelNativeDiffView: View {
    let diff: ReviewPanelParsedDiff

    var body: some View {
        GeometryReader { geometry in
            ScrollView([.horizontal, .vertical]) {
                LazyVStack(alignment: .leading, spacing: 0) {
                    ForEach(diff.lines) { line in
                        ReviewPanelDiffRow(
                            line: line,
                            minimumWidth: geometry.size.width
                        )
                    }
                }
                .padding(.vertical, 4)
            }
        }
        .background(Color("BgElevated"))
        .textSelection(.enabled)
        .accessibilityIdentifier("reviewPanel.nativeDiff")
    }
}

private struct ReviewPanelDiffRow: View {
    let line: ReviewPanelDiffLine
    let minimumWidth: CGFloat

    @ScaledMetric(relativeTo: .footnote) private var gutterWidth: CGFloat = 42
    @ScaledMetric(relativeTo: .footnote) private var prefixWidth: CGFloat = 22

    var body: some View {
        Group {
            switch line.kind {
            case .hunk:
                Text(line.text.isEmpty ? " " : line.text)
                    .font(.system(.footnote, design: .monospaced).weight(.medium))
                    .foregroundStyle(Color("TextAccent"))
                    .fixedSize(horizontal: true, vertical: false)
                    .padding(.horizontal, 14)
                    .padding(.vertical, 6)
                    .frame(minWidth: minimumWidth, alignment: .leading)
                    .background(Color("BgAccent").opacity(0.7))

            case .metadata, .fileHeader:
                Text(line.text.isEmpty ? " " : line.text)
                    .font(.system(.caption, design: .monospaced))
                    .foregroundStyle(line.kind == .fileHeader ? Color("TextSecondary") : Color("TextTertiary"))
                    .fixedSize(horizontal: true, vertical: false)
                    .padding(.horizontal, 14)
                    .padding(.vertical, 4)
                    .frame(minWidth: minimumWidth, alignment: .leading)
                    .background(Color("BgTertiary").opacity(line.kind == .fileHeader ? 0.75 : 0.4))

            case .context, .addition, .deletion:
                HStack(alignment: .firstTextBaseline, spacing: 0) {
                    Text(line.oldLine.map { String($0) } ?? "")
                        .frame(width: gutterWidth, alignment: .trailing)
                    Text(line.newLine.map { String($0) } ?? "")
                        .frame(width: gutterWidth, alignment: .trailing)
                    Text(line.prefix)
                        .frame(width: prefixWidth, alignment: .center)
                    Text(line.text.isEmpty ? " " : line.text)
                        .fixedSize(horizontal: true, vertical: false)
                        .padding(.trailing, 18)
                }
                .font(.system(.footnote, design: .monospaced))
                .monospacedDigit()
                .foregroundStyle(foreground)
                .padding(.vertical, 2)
                .frame(minWidth: minimumWidth, alignment: .leading)
                .background(rowBackground)
            }
        }
    }

    private var foreground: Color {
        switch line.kind {
        case .addition: return Color("TextGreen")
        case .deletion: return Color("TextRed")
        default: return Color("TextPrimary")
        }
    }

    private var rowBackground: Color {
        switch line.kind {
        case .addition: return Color("BgGreen")
        case .deletion: return Color("BgRed")
        default: return Color.clear
        }
    }
}

private struct ReviewPanelSharedFile: Transferable {
    let url: URL

    static var transferRepresentation: some TransferRepresentation {
        FileRepresentation(exportedContentType: .data) { file in
            SentTransferredFile(file.url)
        }
    }
}
