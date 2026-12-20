import SwiftUI
import UIKit
import Combine
import QuickLook
import PhotosUI
import QuickLookThumbnailing
import UniformTypeIdentifiers
import CoreTransferable

// Local transfer and thumbnail lifetime. The generated Body nodes provide all visible controls.
final class LocalAttachment: Identifiable, Transferable, Sendable {
    let id: UUID
    let url: URL
    let name: String
    let isMovie: Bool
    let isImage: Bool

    init(png: Data) throws {
        let identifier = UUID()
        id = identifier
        name = identifier.uuidString + ".png"
        isMovie = false
        isImage = true
        let destination = FileManager.default.temporaryDirectory.appendingPathComponent(name)
        try png.write(to: destination, options: .atomic)
        url = destination
    }

    init(copying original: URL) throws {
        let type = UTType(filenameExtension: original.pathExtension)
        name = original.lastPathComponent
        isMovie = type?.conforms(to: .movie) == true
        isImage = type?.conforms(to: .image) == true
        let identifier = UUID()
        id = identifier
        let file = FileManager.default.temporaryDirectory.appendingPathComponent(identifier.uuidString)
        url = original.pathExtension.isEmpty ? file : file.appendingPathExtension(original.pathExtension)
        guard try original.resourceValues(forKeys: [.isRegularFileKey]).isRegularFile == true else {
            throw CocoaError(.fileReadUnsupportedScheme)
        }
        try FileManager.default.copyItem(at: original, to: url)
    }

    deinit { try? FileManager.default.removeItem(at: url) }

    static var transferRepresentation: some TransferRepresentation {
        FileRepresentation(importedContentType: .data) { received in
            try LocalAttachment(copying: received.file)
        }
    }
}

@MainActor
final class LocalFiles: ObservableObject {
    @Published private(set) var items: [LocalAttachment] = []
    @Published private(set) var previews: [UUID: UIImage] = [:]
    @Published var photos = false
    @Published var documents = false
    @Published var videos = false
    @Published var screenshots = false
    @Published var previewURL: URL?

    func paste(_ images: [UIImage]) {
        Task {
            for image in images {
                guard let png = image.pngData() else { continue }
                do {
                    let item = try await Task.detached(priority: .userInitiated) {
                        try LocalAttachment(png: png)
                    }.value
                    append(item)
                } catch { print("Image paste failed", error.localizedDescription) }
            }
        }
    }

    func choose(_ action: String) {
        switch action {
        case "files": documents = true
        case "videos", "allPhotos", "screenshots":
            screenshots = action == "screenshots"
            videos = action == "videos"
            photos = true
        default: break
        }
    }
    func remove(_ item: LocalAttachment) {
        if previewURL == item.url { previewURL = nil }
        items.removeAll { $0.id == item.id }
        previews[item.id] = nil
    }
    func append(_ item: LocalAttachment) {
        items.append(item)
        let request = QLThumbnailGenerator.Request(fileAt: item.url, size: CGSize(width: 80, height: 80),
                                                   scale: 3, representationTypes: .all)
        QLThumbnailGenerator.shared.generateBestRepresentation(for: request) { [weak self] result, _ in
            Task { @MainActor in
                guard let self, self.items.contains(where: { $0.id == item.id }) else { return }
                self.previews[item.id] = result?.uiImage
            }
        }
    }
}

// Bridge for the UIViewRepresentable identified by the extracted makeUIView symbol.
@MainActor
final class ImagePasteTextView: UITextView {
    weak var attachments: LocalFiles?

    override func canPerformAction(_ action: Selector, withSender sender: Any?) -> Bool {
        if action == #selector(paste(_:)), isEditable, attachments != nil,
           UIPasteboard.general.hasImages { return true }
        return super.canPerformAction(action, withSender: sender)
    }

    override func paste(_ sender: Any?) {
        guard isEditable else { return }
        if let attachments, UIPasteboard.general.hasImages,
           let images = UIPasteboard.general.images, !images.isEmpty {
            attachments.paste(images)
            return
        }
        super.paste(sender)
    }
}

@MainActor
struct PasteAwareTextView: UIViewRepresentable {
    @Binding var text: String
    let files: LocalFiles?

    @MainActor
    final class Coordinator: NSObject, UITextViewDelegate {
        var binding: Binding<String>
        init(_ binding: Binding<String>) { self.binding = binding }
        func textViewDidChange(_ textView: UITextView) {
            // Hide the prompt during composition. updateUIView never replaces marked text.
            if binding.wrappedValue != textView.text { binding.wrappedValue = textView.text }
        }
    }

    func makeCoordinator() -> Coordinator { Coordinator($text) }
    func makeUIView(context: Context) -> ImagePasteTextView {
        let view = ImagePasteTextView(frame: .zero, textContainer: nil)
        view.delegate = context.coordinator // 0xc733e8
        view.backgroundColor = .clear // 0xc73424
        view.textContainerInset = UIEdgeInsets(top: 3.0, left: 0, bottom: 0, right: 0) // 0xc73440
        view.textContainer.lineFragmentPadding = 0 // 0xc7345c
        view.contentInsetAdjustmentBehavior = .never // 0xc73470
        view.alwaysBounceVertical = false // 0xc7347c
        view.adjustsFontForContentSizeCategory = true // 0xc7348c
        view.smartInsertDeleteType = .no // 0xc73498
        view.accessibilityIdentifier = "composer.promptTextField" // 0xc734c0
        view.font = UIFont.preferredFont(forTextStyle: .body) // 0xc734d4
        view.textColor = UIColor(named: "TextPrimary") ?? .label // 0xc734e0
        view.text = text // 0xc73538
        view.attachments = files
        return view
    }

    func updateUIView(_ view: ImagePasteTextView, context: Context) {
        context.coordinator.binding = $text
        view.attachments = files
        if view.markedTextRange == nil && view.text != text { view.text = text }
    }

    func sizeThatFits(_ proposal: ProposedViewSize, uiView: ImagePasteTextView,
                      context: Context) -> CGSize? {
        guard let width = proposal.width, width.isFinite, width > 0 else { return nil }
        let fit = uiView.sizeThatFits(CGSize(width: width, height: .greatestFiniteMagnitude))
        return CGSize(width: width, height: min(proposal.height ?? fit.height, fit.height))
    }
}

@MainActor
struct LocalFilesScope: View {
    @StateObject private var files = LocalFiles()
    let content: (LocalFiles) -> AnyView
    init(content: @escaping (LocalFiles) -> AnyView) { self.content = content }
    var body: some View { content(files).quickLookPreview($files.previewURL) }
}

@MainActor
struct AttachmentPickerAdapter: ViewModifier {
    @ObservedObject var files: LocalFiles
    @State private var picks: [PhotosPickerItem] = []
    @Environment(\.dismiss) private var dismiss
    func body(content: Content) -> some View {
        content
            .photosPicker(isPresented: $files.photos, selection: $picks,
                          matching: files.screenshots ? .screenshots : (files.videos ? .videos : .images))
            .onChange(of: picks) { _, selection in
                guard !selection.isEmpty else { return }
                picks = []
                Task {
                    var added = false
                    for pick in selection {
                        do {
                            if let item = try await pick.loadTransferable(type: LocalAttachment.self) {
                                files.append(item)
                                added = true
                            }
                        } catch { print("Media import failed", error.localizedDescription) }
                    }
                    if added { dismiss() }
                }
            }
            .fileImporter(isPresented: $files.documents, allowedContentTypes: [.data],
                          allowsMultipleSelection: true) { result in
                guard case let .success(urls) = result else { return }
                Task {
                    var added = false
                    for url in urls {
                        do {
                            let item = try await Task.detached(priority: .userInitiated) {
                                let scoped = url.startAccessingSecurityScopedResource()
                                defer { if scoped { url.stopAccessingSecurityScopedResource() } }
                                return try LocalAttachment(copying: url)
                            }.value
                            files.append(item)
                            added = true
                        } catch { print("File import failed", error.localizedDescription) }
                    }
                    if added { dismiss() }
                }
            }
    }
}
