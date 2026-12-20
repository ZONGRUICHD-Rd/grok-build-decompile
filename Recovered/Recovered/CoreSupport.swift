import SwiftUI

struct RemoteWelcome: View {
    let pair: () -> Void
    @State private var help = false

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                Image(systemName: "laptopcomputer.and.iphone")
                    .font(.system(size: 56, weight: .light)).padding(.top, 24)
                Text("Remote Control").font(.custom("CursorGothic-Bold", size: 30, relativeTo: .title))
                if help {
                    Text("Turn on “Control local agents from your phone” in Remote Control settings on your computer.")
                        .accessibilityIdentifier("remoteControlNux.noComputer")
                    Button("Back") { help = false }.accessibilityIdentifier("remoteControlNux.back")
                } else {
                    VStack(alignment: .leading, spacing: 20) {
                        Label("Agents keep running on your computer", systemImage: "laptopcomputer.and.iphone")
                        Label("Start chats on your computer from anywhere", systemImage: "bubble.left.and.text.bubble.right")
                        Label("Follow along as agents work, and answer when they ask", systemImage: "arrow.triangle.2.circlepath")
                        Label("Pick up any chat from your computer where you left off", systemImage: "clock")
                    }.labelStyle(.titleAndIcon).accessibilityIdentifier("remoteControlNux.welcome")
                    Button(action: pair) {
                        Text("Pair with Your Computer").frame(maxWidth: .infinity).padding(.vertical, 6)
                    }.buttonStyle(.borderedProminent).accessibilityIdentifier("remoteControlNux.welcome.pair")
                    Button("No computer?") { help = true }.accessibilityIdentifier("remoteControlNux.welcome.noComputer")
                }
                Text("Preview only · No device will be connected.").font(.footnote).foregroundStyle(.secondary)
            }.padding(24).frame(maxWidth: 520)
        }.accessibilityIdentifier("remoteControlNux.screen")
    }
}

struct CommandPicker: View {
    @Binding var draft: String
    @State private var search = ""
    @Environment(\.dismiss) private var dismiss
    private let commands = ["explain", "fix", "edit", "test", "review", "summarize"]

    var body: some View {
        NavigationStack {
            List {
                Section("Local prompt shortcuts") {
                    ForEach(commands.filter { search.isEmpty || $0.localizedCaseInsensitiveContains(search) }, id: \.self) { command in
                        Button {
                            if draft.hasSuffix("/") { draft.removeLast() }
                            if let last = draft.last, !last.isWhitespace { draft += " " }
                            draft += "/" + command + " "
                            dismiss()
                        } label: { Label("/" + command, systemImage: "command") }
                    }
                }
            }
            .searchable(text: $search, prompt: "Skills, commands...")
            .navigationTitle("Skills & Commands").navigationBarTitleDisplayMode(.inline)
            .toolbar { Button("Close") { dismiss() }.accessibilityIdentifier("slashSheet.close") }
        }.accessibilityIdentifier("slashSheet.sheet")
    }
}

// Expose the entire extracted tree separately from the rebuilt interactive screens.
// Standalone modifiers and generic container previews may have no content.
struct ComponentBrowser: View {
    private struct Entry: Decodable, Identifiable {
        let module, name: String
        let getter: String?
        let children: [String]
        var id: String { name }
    }
    private static let entries: [Entry] = {
        guard let url = Bundle.main.url(forResource: "ViewIndex", withExtension: "json"),
              let data = try? Data(contentsOf: url) else { return [] }
        return (try? JSONDecoder().decode([Entry].self, from: data)) ?? []
    }()
    @State private var query = ""
    @State private var selected: Entry?
    var body: some View {
        let filtered = Self.entries.filter {
            query.isEmpty || $0.name.localizedCaseInsensitiveContains(query) || $0.module.localizedCaseInsensitiveContains(query)
        }
        List {
            Section {
                Text("Raw SwiftUI structures · Missing state, content and modifiers can leave gaps in these previews.")
                    .foregroundStyle(.secondary).font(.footnote)
            }
            ForEach(Set(filtered.map(\.module)).sorted(), id: \.self) { module in
                Section(module) {
                    ForEach(filtered.filter { $0.module == module }) { entry in
                        Button { selected = entry } label: {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(entry.name).lineLimit(2)
                                Text(entry.getter ?? "Type metadata").font(.caption.monospaced()).foregroundStyle(.secondary)
                            }
                        }
                    }
                }
            }
        }
        .searchable(text: $query, prompt: "Search views and modules")
        .navigationTitle("Components (\(filtered.count))")
        .sheet(item: $selected) { entry in
            NavigationStack {
                VStack(spacing: 0) {
                    if !entry.children.isEmpty {
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack {
                                ForEach(entry.children, id: \.self) { name in
                                    Button(name) { selected = Self.entries.first { $0.name == name } }
                                        .buttonStyle(.bordered).font(.caption)
                                }
                            }.padding(.horizontal)
                        }.padding(.vertical, 6)
                    }
                    Projection().start(entry.name).id(entry.name).frame(maxWidth: .infinity, maxHeight: .infinity)
                }
                .navigationTitle(entry.name).navigationBarTitleDisplayMode(.inline)
                .toolbar { Button("Close") { selected = nil } }
            }
        }
    }
}

import PencilKit

struct LocalCamera: UIViewControllerRepresentable {
    let completion: (UIImage?) -> Void
    func makeCoordinator() -> Delegate { Delegate(completion) }
    func makeUIViewController(context: Context) -> UIImagePickerController {
        let camera = UIImagePickerController()
        camera.sourceType = .camera
        camera.delegate = context.coordinator
        return camera
    }
    func updateUIViewController(_ camera: UIImagePickerController, context: Context) {}
    final class Delegate: NSObject, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
        let completion: (UIImage?) -> Void
        init(_ completion: @escaping (UIImage?) -> Void) { self.completion = completion }
        func imagePickerControllerDidCancel(_ picker: UIImagePickerController) { completion(nil) }
        func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey:Any]) {
            completion(info[.originalImage] as? UIImage)
        }
    }
}

struct DrawingLayer: UIViewRepresentable {
    let canvas: PKCanvasView
    func makeUIView(context: Context) -> PKCanvasView {
        canvas.drawingPolicy = .anyInput
        canvas.backgroundColor = .clear
        canvas.isOpaque = false
        canvas.isScrollEnabled = false
        canvas.tool = PKInkingTool(.pen, color: .systemRed, width: 4)
        return canvas
    }
    func updateUIView(_ uiView: PKCanvasView, context: Context) {}
}

struct MarkupView: View {
    let source: UIImage
    let save: (Data) -> Void
    @State private var canvas = PKCanvasView()
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            Image(uiImage: source).resizable().scaledToFit()
                .overlay { DrawingLayer(canvas: canvas) }
                .navigationTitle("Markup")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) { Button("Cancel") { dismiss() } }
                    ToolbarItemGroup(placement: .primaryAction) {
                        Button { canvas.drawing = PKDrawing() } label: { Image(systemName: "trash") }
                        Button("Done") {
                            guard canvas.bounds.width > 0 else { return }
                            let rect = CGRect(origin: .zero, size: source.size)
                            let ink = canvas.drawing.image(from: canvas.bounds, scale: source.size.width / canvas.bounds.width)
                            let format = UIGraphicsImageRendererFormat()
                            format.scale = 1
                            save(UIGraphicsImageRenderer(size: source.size, format: format).pngData { _ in
                                source.draw(in: rect)
                                ink.draw(in: rect)
                            })
                            dismiss()
                        }
                    }
                }
        }
    }
}
