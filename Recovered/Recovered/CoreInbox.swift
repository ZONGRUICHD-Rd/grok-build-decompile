import SwiftUI
import QuickLook
import Combine

// Local UI fixtures only. No pairing credentials, network calls or fabricated assistant replies.
private struct PreviewTurn: Identifiable {
    let id = UUID()
    let text: String
    let attachments: [LocalAttachment]
}

@MainActor
private final class PreviewAgent: ObservableObject, Identifiable {
    let id = UUID()
    let files = LocalFiles()
    @Published var draft = ""
    @Published var turns: [PreviewTurn] = []
    var title: String {
        guard let first = turns.first else { return "New Agent" }
        return first.text.isEmpty ? first.attachments.first?.name ?? "Attachment" : String(first.text.prefix(56))
    }
    func submit() {
        let text = draft.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty || !files.items.isEmpty else { return }
        turns.append(PreviewTurn(text: text, attachments: files.items))
        draft = ""
        for item in files.items { files.remove(item) }
    }
}

private enum CoreRoute: Hashable {
    case all, pinned, computer, chat(UUID)
}

private enum CoreSheet: String, Identifiable {
    case search, profile, trust
    var id: String { rawValue }
}

@MainActor
struct CoreInbox: View {
    @State private var path: [CoreRoute] = []
    @State private var agents: [PreviewAgent] = []
    @State private var pinned: Set<UUID> = []
    @State private var fresh = PreviewAgent()
    @State private var sheet: CoreSheet?
    @State private var search = ""
    @State private var demo = false
    @State private var offline = false
    @State private var workspaces = ProcessInfo.processInfo.environment["RECOVER_WORKSPACES"] == "1"

    var body: some View {
        NavigationStack(path: $path) {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    HStack(spacing: 12) {
                        tile("All", .inbox, agents.count, .all)
                            .accessibilityIdentifier("inbox.statusTile.all")
                        tile("Pinned", .pin, pinned.count, .pinned)
                    }.accessibilityIdentifier("inbox.statusTiles")
                    if !agents.isEmpty {
                        section("Agents", .agent)
                        ForEach(agents) { agent in row(agent) }
                    }
                    remoteSection
                }.padding(.horizontal, 18).padding(.vertical, 12)
            }
            .background(Color("BgChrome"))
            .navigationTitle(workspaces ? "Workspaces" : "Inbox")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button { sheet = .profile } label: { CoreIcon.account.image(22) }
                        .accessibilityLabel("Profile").accessibilityIdentifier("inbox.toolbar.profile")
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button { search = ""; sheet = .search } label: { CoreIcon.search.image(22) }
                        .accessibilityLabel("Search").accessibilityIdentifier("inbox.toolbar.search")
                }
            }
            .safeAreaInset(edge: .bottom) {
                CoreComposer(agent: fresh, floating: true) {
                    fresh.submit()
                    guard !fresh.turns.isEmpty else { return }
                    let agent = fresh
                    fresh = PreviewAgent()
                    agents.insert(agent, at: 0)
                    path.append(.chat(agent.id))
                }.id(fresh.id)
            }
            .navigationDestination(for: CoreRoute.self) { route in
                switch route {
                case .all: agentList(agents, title: "All")
                case .pinned: agentList(agents.filter { pinned.contains($0.id) }, title: "Pinned")
                case .computer: computer
                case .chat(let id):
                    if let agent = agents.first(where: { $0.id == id }) {
                        CoreConversation(agent: agent).id(id)
                    }
                }
            }
            .sheet(item: $sheet) { selection in
                NavigationStack {
                    sheetBody(selection)
                        .toolbar {
                            ToolbarItem(placement: .confirmationAction) {
                                Button("Done") { sheet = nil }
                            }
                        }
                }
            }
        }.tint(.primary)
    }

    private func section(_ title: String, _ icon: CoreIcon) -> some View {
        HStack { icon.image(); Text(title).font(.custom("CursorGothic-Bold", size: 17, relativeTo: .headline)) }
    }

    private func tile(_ title: String, _ icon: CoreIcon, _ count: Int, _ route: CoreRoute) -> some View {
        NavigationLink(value: route) {
            VStack(alignment: .leading, spacing: 16) {
                HStack { icon.image(20); Spacer(); Text(String(count)).monospacedDigit() }
                Text(title).font(.custom("CursorGothic-Regular", size: 16, relativeTo: .subheadline))
            }
            .padding(16).background(Color("BgElevated"), in: RoundedRectangle(cornerRadius: 18))
        }.buttonStyle(.plain)
    }

    private func row(_ agent: PreviewAgent) -> some View {
        HStack(spacing: 12) {
            Button {
                sheet = nil
                path.append(.chat(agent.id))
            } label: {
                HStack(spacing: 12) {
                    CoreIcon.agent.image(20)
                    VStack(alignment: .leading, spacing: 4) {
                        Text(agent.title).font(.custom("CursorGothic-Regular", size: 17, relativeTo: .body)).lineLimit(1)
                        Text("Local preview").font(.caption).foregroundStyle(.secondary)
                    }
                    Spacer()
                }.contentShape(Rectangle())
            }.buttonStyle(.plain)
            Button {
                if !pinned.insert(agent.id).inserted { pinned.remove(agent.id) }
            } label: {
                Image(systemName: pinned.contains(agent.id) ? "pin.fill" : "pin")
                    .frame(width: 40, height: 40)
            }.buttonStyle(.borderless).accessibilityLabel(pinned.contains(agent.id) ? "Unpin" : "Pin")
        }
    }

    private var remoteSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Remote Control").font(.custom("CursorGothic-Bold", size: 17, relativeTo: .headline))
                    .accessibilityIdentifier("inbox.remoteControlSectionHeader")
                Spacer()
                Menu {
                    Toggle("Show preview computer", isOn: $demo)
                    Button("Preview authorization") { sheet = .trust }
                } label: { Image(systemName: "ellipsis").frame(width: 44, height: 40) }
                .accessibilityLabel("Remote Control preview options")
            }
            if demo {
                NavigationLink(value: CoreRoute.computer) {
                    HStack(spacing: 12) {
                        CoreIcon.laptop.image(22)
                        Text("Preview Mac")
                        Spacer()
                        Text(offline ? "Offline" : "Demo").font(.caption).foregroundStyle(.secondary)
                        Image(systemName: "chevron.right").font(.caption)
                    }.padding().background(Color("BgElevated"), in: RoundedRectangle(cornerRadius: 16))
                }.accessibilityIdentifier("inbox.remoteControl.computer.demo")
            } else {
                VStack(spacing: 10) {
                    CoreIcon.laptop.image(32)
                    Text("No Computers Yet").font(.headline)
                    Text("Control your computer’s agents from here").font(.subheadline).foregroundStyle(.secondary)
                    Button("Preview Remote Control") { demo = true }
                        .buttonStyle(.bordered).padding(.top, 6)
                }
                .multilineTextAlignment(.center).frame(maxWidth: .infinity).padding(.vertical, 28)
                .background(Color("BgElevated"), in: RoundedRectangle(cornerRadius: 20))
                .accessibilityIdentifier("inbox.remoteControl.noDevices")
            }
        }
    }

    private func agentList(_ items: [PreviewAgent], title: String) -> some View {
        List { ForEach(items) { agent in row(agent) } }
            .overlay {
                if items.isEmpty {
                    ContentUnavailableView {
                        Label("No Agents", systemImage: "tray")
                    } description: {
                        Text("Create a local preview to explore the conversation.")
                    } actions: { Button("Create Agent") { createAgent() } }
                }
            }.navigationTitle(title)
    }

    private func createAgent() {
        let agent = PreviewAgent()
        agents.insert(agent, at: 0)
        path.append(.chat(agent.id))
    }

    @ViewBuilder private var computer: some View {
        Group {
            if offline {
                ContentUnavailableView {
                    Label("Preview Mac Is Offline", systemImage: "laptopcomputer")
                } description: {
                    Text("This is a simulated connection state.")
                } actions: { Button("Check Again") { offline = false }.accessibilityIdentifier("remoteControl.sessions.retry") }
                .accessibilityIdentifier("remoteControl.sessions.offline")
            } else {
                agentList(agents, title: "Preview Mac").accessibilityIdentifier("remoteControl.sessions.list")
            }
        }
        .navigationTitle("Preview Mac")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Menu {
                    Button("Create Agent") { createAgent() }.disabled(offline)
                        .accessibilityIdentifier("remoteControl.sessions.create")
                    Button("Preview authorization") { sheet = .trust }
                    Toggle("Simulate offline", isOn: $offline)
                } label: { Image(systemName: "ellipsis") }
            }
        }
    }

    @ViewBuilder private func sheetBody(_ selection: CoreSheet) -> some View {
        switch selection {
        case .search:
            let matches = agents.filter { search.isEmpty || $0.title.localizedCaseInsensitiveContains(search) }
            List { ForEach(matches) { agent in row(agent) } }
                .overlay { if matches.isEmpty { ContentUnavailableView.search(text: search) } }
                .searchable(text: $search, prompt: "Agents...")
                .navigationTitle("Search").accessibilityIdentifier("search.sheet")
        case .profile:
            Form {
                Section("Local preview") {
                    Toggle("Workspaces", isOn: $workspaces)
                    Toggle("Show preview computer", isOn: $demo)
                    Text("No computer is connected. Drafts and messages stay in memory until you quit.")
                        .font(.footnote).foregroundStyle(.secondary)
                }
                NavigationLink("Acknowledgements") { Projection().render("AcknowledgementsView") }
            }.navigationTitle("Profile")
        case .trust:
            VStack(spacing: 18) {
                HStack { Image(systemName: "laptopcomputer"); Image(systemName: "iphone") }.font(.largeTitle)
                Text("Approve on your computer").font(.title2.bold())
                Text("•••  •••").font(.largeTitle.monospaced()).accessibilityIdentifier("remoteControl.trust.code")
                Text("Waiting for approval…").foregroundStyle(.secondary)
                Text("Preview only · No authorization request sent").font(.caption)
            }.multilineTextAlignment(.center).padding()
                .navigationTitle("Authorize This Device").navigationBarTitleDisplayMode(.inline)
                .accessibilityIdentifier("remoteControl.trust.pending")
        }
    }
}

@MainActor
private struct CoreConversation: View {
    @ObservedObject var agent: PreviewAgent
    @State private var preview: URL?

    var body: some View {
        ScrollViewReader { proxy in
            ScrollView {
                LazyVStack(alignment: .trailing, spacing: 18) {
                    Text("Local preview · Nothing is sent to a computer")
                        .font(.caption).foregroundStyle(.secondary).frame(maxWidth: .infinity)
                    ForEach(agent.turns) { turn in
                        VStack(alignment: .leading, spacing: 8) {
                            ForEach(turn.attachments) { item in
                                Button { preview = item.url } label: {
                                    Label(item.name, systemImage: "paperclip").lineLimit(1)
                                }
                            }
                            if !turn.text.isEmpty { Text(turn.text).textSelection(.enabled) }
                        }
                        .padding(14).background(Color("BgElevated"), in: RoundedRectangle(cornerRadius: 18))
                        .padding(.leading, 36).id(turn.id)
                    }
                }.padding()
            }
            .onChange(of: agent.turns.count, initial: true) { _, _ in
                if let last = agent.turns.last { proxy.scrollTo(last.id, anchor: .bottom) }
            }
        }
        .overlay {
            if agent.turns.isEmpty {
                ContentUnavailableView("New Agent", systemImage: "bubble.left",
                    description: Text("Messages from this agent will appear here."))
                    .accessibilityIdentifier("remoteControl.conversation.waiting")
            }
        }
        .background(Color("BgChrome"))
        .scrollDismissesKeyboard(.interactively)
        .navigationTitle(agent.title).navigationBarTitleDisplayMode(.inline)
        .safeAreaInset(edge: .bottom) {
            CoreComposer(agent: agent, floating: false) { agent.submit() }
        }
        .quickLookPreview($preview)
    }
}

@MainActor
private struct CoreComposer: View {
    @ObservedObject var agent: PreviewAgent
    @ObservedObject var files: LocalFiles
    let floating: Bool
    let submit: () -> Void
    @State private var context = false
    @State private var models = false
    @State private var query = ""

    init(agent: PreviewAgent, floating: Bool, submit: @escaping () -> Void) {
        self.agent = agent
        self.files = agent.files
        self.floating = floating
        self.submit = submit
    }

    private var canSubmit: Bool {
        !agent.draft.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty || !files.items.isEmpty
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            if !files.items.isEmpty { attachments }
            ZStack(alignment: .topLeading) {
                if agent.draft.isEmpty {
                    Text(floating ? "Plan, ask, build..." : "Draft a task, message...")
                        .foregroundStyle(.secondary).padding(.top, 3).allowsHitTesting(false)
                }
                PasteAwareTextView(text: $agent.draft, files: files)
                    .frame(minHeight: 42, maxHeight: 128).fixedSize(horizontal: false, vertical: true)
            }.padding(.horizontal, 6)
            HStack(spacing: 8) {
                Button { context = true } label: {
                    CoreIcon.add.image().frame(width: 38, height: 38).background(.quaternary, in: Circle())
                }.accessibilityLabel("Add context").accessibilityIdentifier("composer.addContextButton")
                Button { query = ""; models = true } label: {
                    HStack(spacing: 5) { Text("Auto"); CoreIcon.chevronDown.image(13) }
                        .font(.subheadline.weight(.medium)).frame(minHeight: 40)
                }.accessibilityIdentifier("composer.modelButton")
                Spacer()
                Text("Local preview").font(.caption2).foregroundStyle(.secondary)
                Button(action: submit) {
                    CoreIcon.arrowUp.image(20).foregroundStyle(Color(uiColor: .systemBackground))
                        .frame(width: 38, height: 38).background(Color.primary, in: Circle())
                }
                .disabled(!canSubmit).opacity(canSubmit ? 1 : 0.3)
                .accessibilityLabel("Add local message").accessibilityIdentifier("composer.sendButton")
            }
        }
        .padding(12).background(Color("BgElevated"), in: RoundedRectangle(cornerRadius: 26))
        .overlay { RoundedRectangle(cornerRadius: 26).stroke(.quaternary, lineWidth: 0.5) }
        .shadow(color: .black.opacity(0.07), radius: 12, y: 3)
        .padding(.horizontal, 12).padding(.vertical, 8)
        .quickLookPreview($files.previewURL)
        .sheet(isPresented: $context) {
            NavigationStack {
                List(Projection.actions, id: \.index) { action in
                    Button { files.choose(action.key) } label: {
                        HStack(spacing: 14) {
                            Text(verbatim: action.glyph).font(.custom("CursorIcons16-Regular", size: 20))
                                .accessibilityHidden(true)
                            Text(action.title)
                        }
                    }.disabled(!["allPhotos", "videos", "files"].contains(action.key))
                }
                .navigationTitle("Context").navigationBarTitleDisplayMode(.inline)
                .toolbar { Button("Close") { context = false }.accessibilityIdentifier("contextSheet.close") }
            }
            .modifier(AttachmentPickerAdapter(files: files)).presentationDetents([.medium, .large])
        }
        .sheet(isPresented: $models) {
            NavigationStack {
                List {
                    if query.isEmpty || "Auto".localizedCaseInsensitiveContains(query) {
                        Button { models = false } label: {
                            HStack { Text("Auto"); Spacer(); CoreIcon.check.image() }
                        }
                    }
                    Text("Local preview · No models connected")
                        .font(.footnote).foregroundStyle(.secondary)
                }
                .searchable(text: $query, prompt: "Models...")
                .navigationTitle("Model").navigationBarTitleDisplayMode(.inline)
                .toolbar { Button("Close") { models = false }.accessibilityIdentifier("modelsSheet.close") }
            }.presentationDetents([.medium, .large]).accessibilityIdentifier("modelsSheet.sheet")
        }
    }

    private var attachments: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                ForEach(files.items) { item in
                    ZStack(alignment: .topTrailing) {
                        Button { files.previewURL = item.url } label: {
                            Group {
                                if let image = files.previews[item.id] {
                                    Image(uiImage: image).resizable().scaledToFill()
                                } else {
                                    Text(item.name).font(.caption2).lineLimit(2)
                                }
                            }.frame(width: 72, height: 72).clipShape(RoundedRectangle(cornerRadius: 12))
                        }.accessibilityLabel(item.name)
                        Button { files.remove(item) } label: {
                            Image(systemName: "xmark.circle.fill").symbolRenderingMode(.palette)
                                .foregroundStyle(.white, .black.opacity(0.7)).padding(3)
                        }.accessibilityLabel("Remove " + item.name)
                    }
                }
            }
        }
    }
}
