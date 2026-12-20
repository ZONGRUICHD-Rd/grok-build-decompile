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
    @Published var name = ""
    @Published var sideChats: [PreviewAgent] = []
    @Published var plan = ""
    @Published var followups: [String] = []
    @Published var mode = "Ask"
    @Published var runtime = "Local"
    @Published var model = "Auto"
    @Published var workspace = ""
    @Published var draft = ""
    @Published var turns: [PreviewTurn] = []
    var title: String {
        if !name.isEmpty { return name }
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
    case all, pinned, archived, computer, chat(UUID)
}

private enum CoreSheet: String, Identifiable {
    case search, profile, trust, workspace, customize, introduction, components
    var id: String { rawValue }
}

@MainActor
struct CoreInbox: View {
    @State private var path: [CoreRoute] = []
    @State private var agents: [PreviewAgent] = []
    @State private var pinned: Set<UUID> = []
    @State private var archived: Set<UUID> = []
    @State private var editing: PreviewAgent?
    @State private var newName = ""
    @AppStorage("cursorIOS.workspacePanel.selection.v1") private var selection = ""
    private var workspaceTitle: String { WorkspacePanel.displayName(selection) }
    @AppStorage("core.appearance") private var appearance = "system"
    @AppStorage("core.showRemote") private var showRemote = true
    @AppStorage("core.showTiles") private var showTiles = true
    @AppStorage("core.pinFirst") private var pinFirst = true
    @Environment(\.horizontalSizeClass) private var sizeClass
    @State private var didCapture = false
    private var active: [PreviewAgent] {
        let visible = agents.filter { !archived.contains($0.id) }
        guard pinFirst else { return visible }
        return visible.filter { pinned.contains($0.id) } + visible.filter { !pinned.contains($0.id) }
    }
    @State private var fresh = PreviewAgent()
    @State private var sheet: CoreSheet?
    @State private var search = ""
    @State private var demo = false
    @State private var offline = false
    @State private var workspaces = ProcessInfo.processInfo.environment["RECOVER_WORKSPACES"] == "1"

    var body: some View {
        Group {
            if sizeClass == .regular {
                NavigationSplitView {
                    List {
                        Button("Inbox", systemImage: "tray") { path.removeAll() }
                        Button("Workspaces", systemImage: "folder") { sheet = .workspace }
                        Button("Search", systemImage: "magnifyingglass") { search = ""; sheet = .search }
                        Section("Agents") { ForEach(active) { agent in row(agent) } }
                    }.navigationTitle("Agents")
                } detail: { mainStack }
            } else { mainStack }
        }
        .preferredColorScheme(appearance == "system" ? nil : (appearance == "dark" ? .dark : .light))
        .onAppear { captureState() }
        #if targetEnvironment(simulator) && DEBUG
        .task {
            guard let state = ProcessInfo.processInfo.environment["RECOVER_CAPTURE"] else { return }
            do {
                try await Task.sleep(for: .seconds(2))
                let flag = URL.documentsDirectory.appendingPathComponent("preview-ready")
                try Data(state.utf8).write(to: flag, options: .atomic)
            } catch {}
        }
        #endif
    }

    private func captureState() {
        #if targetEnvironment(simulator) && DEBUG
        guard !didCapture, let state = ProcessInfo.processInfo.environment["RECOVER_CAPTURE"] else { return }
        didCapture = true
        switch state {
        case "search": sheet = .search
        case "components": sheet = .components
        case "customize": sheet = .customize
        case "workspace": sheet = .workspace
        case "profile": sheet = .profile
        case "intro": sheet = .introduction
        case "conversation", "agents", "review", "details", "side":
            let agent = PreviewAgent()
            agent.draft = "Review the changes to the SwiftUI layout and summarize the remaining work."
            agent.submit()
            agent.plan = "- [x] Inspect the layout\n- [ ] Check the changes"
            agents = [agent]
            if state != "agents" { path = [.chat(agent.id)] }
        case "computer": demo = true; path = [.computer]
        case "trust": sheet = .trust
        default: break
        }
        #endif
    }

    private var mainStack: some View {
        NavigationStack(path: $path) {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    if showTiles {
                    HStack(spacing: 12) {
                        tile("All", .inbox, active.count, .all)
                            .accessibilityIdentifier("inbox.statusTile.all")
                        tile("Pinned", .pin, pinned.count, .pinned)
                    }.accessibilityIdentifier("inbox.statusTiles")
                    }
                    Button { sheet = .workspace } label: {
                        HStack(spacing: 12) {
                            CoreIcon.folder.image(20)
                            Text(workspaceTitle.isEmpty ? "Add Workspace" : workspaceTitle).lineLimit(1)
                            Spacer()
                            Image(systemName: "chevron.right").font(.caption).foregroundStyle(.secondary)
                        }.padding(16).background(Color("BgElevated"), in: RoundedRectangle(cornerRadius: 16))
                    }.accessibilityIdentifier("inbox.addWorkspace")
                    if !active.isEmpty {
                        VStack(spacing: 12) {
                            HStack { section("Agents", .agent); Spacer(); Button("Show All") { path.append(.all) }.font(.subheadline) }
                            ForEach(active.prefix(6)) { agent in row(agent) }
                        }
                    }
                    if showRemote { remoteSection }
                }.padding(.horizontal, 18).padding(.vertical, 12)
            }
            .background(Color("BgChrome"))
            .navigationTitle(workspaces ? "Workspaces" : "Inbox")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button { sheet = .profile } label: { CoreIcon.account.image(22) }
                        .accessibilityLabel("Profile").accessibilityIdentifier("inbox.toolbar.profile")
                }
                ToolbarItemGroup(placement: .topBarTrailing) {
                    Menu {
                        Button("New Agent", systemImage: "square.and.pencil") { createAgent() }
                        Button("Workspaces", systemImage: "folder") { sheet = .workspace }
                        Button("Archived", systemImage: "archivebox") { path.append(.archived) }
                        Button("Customize", systemImage: "slider.horizontal.3") { sheet = .customize }
                        Button("Remote Control", systemImage: "laptopcomputer") { sheet = .introduction }
                        Button("Component Browser", systemImage: "square.grid.2x2") { sheet = .components }
                    } label: { Image(systemName: "ellipsis") }.accessibilityIdentifier("inbox.toolbar.filter")
                    Button { search = ""; sheet = .search } label: { CoreIcon.search.image(22) }
                        .accessibilityLabel("Search").accessibilityIdentifier("inbox.toolbar.search")
                }
            }
            .safeAreaInset(edge: .bottom) {
                CoreComposer(agent: fresh, floating: true) {
                    fresh.workspace = workspaceTitle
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
                case .all: agentList(active, title: "All")
                case .archived: agentList(agents.filter { archived.contains($0.id) }, title: "Archived")
                case .pinned: agentList(active.filter { pinned.contains($0.id) }, title: "Pinned")
                case .computer: computer
                case .chat(let id):
                    if let agent = agents.first(where: { $0.id == id }) {
                        CoreConversation(agent: agent).id(id)
                    }
                }
            }
            .alert("Rename Agent", isPresented: Binding(get: { editing != nil }, set: { if !$0 { editing = nil } })) {
                TextField("Name", text: $newName)
                Button("Rename") { editing?.name = newName.trimmingCharacters(in: .whitespacesAndNewlines) }
                Button("Cancel", role: .cancel) {}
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
        }.tint(Color.primary)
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
                        Text(agent.workspace.isEmpty ? "Local preview" : agent.workspace).font(.caption).foregroundStyle(.secondary)
                    }
                    Spacer()
                }.contentShape(Rectangle())
            }.buttonStyle(.plain)
            if !archived.contains(agent.id) {
            Button {
                if !pinned.insert(agent.id).inserted { pinned.remove(agent.id) }
            } label: {
                Image(systemName: pinned.contains(agent.id) ? "pin.fill" : "pin")
                    .frame(width: 40, height: 40)
            }.buttonStyle(.borderless).accessibilityLabel(pinned.contains(agent.id) ? "Unpin" : "Pin")
            }
        }
        .contextMenu {
            if sheet == nil {
                Button("Rename Agent", systemImage: "pencil") { newName = agent.title; editing = agent }
            }
            if archived.contains(agent.id) {
                Button("Restore", systemImage: "tray") { archived.remove(agent.id) }
            } else {
                Button("Archive", systemImage: "archivebox") {
                    pinned.remove(agent.id)
                    archived.insert(agent.id)
                }
            }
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
            } else if !active.isEmpty {
                Button { sheet = .introduction } label: {
                    HStack(spacing: 12) {
                        CoreIcon.laptop.image(22)
                        VStack(alignment: .leading, spacing: 4) {
                            Text("No Computers Yet").font(.subheadline.weight(.semibold))
                            Text("Pair with Your Computer").font(.footnote).foregroundStyle(.secondary)
                        }
                        Spacer()
                        Image(systemName: "chevron.right").font(.caption).foregroundStyle(.secondary)
                    }.padding().background(Color("BgElevated"), in: RoundedRectangle(cornerRadius: 16))
                }.accessibilityIdentifier("inbox.remoteControl.noDevices")
            } else {
                VStack(spacing: 10) {
                    CoreIcon.laptop.image(32)
                    Text("No Computers Yet").font(.headline)
                    Text("Control your computer’s agents from here").font(.subheadline).foregroundStyle(.secondary)
                    Button("Pair with Your Computer") { sheet = .introduction }
                        .buttonStyle(.bordered).padding(.top, 6)
                }
                .multilineTextAlignment(.center).frame(maxWidth: .infinity).padding(.vertical, active.isEmpty ? 24 : 14)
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
        agent.workspace = workspaceTitle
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
                agentList(active, title: "Preview Mac").accessibilityIdentifier("remoteControl.sessions.list")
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

    @ViewBuilder private func sheetBody(_ choice: CoreSheet) -> some View {
        switch choice {
        case .search:
            let matches = active.filter { search.isEmpty || $0.title.localizedCaseInsensitiveContains(search) || $0.workspace.localizedCaseInsensitiveContains(search) || $0.turns.contains { $0.text.localizedCaseInsensitiveContains(search) } }
            List { ForEach(matches) { agent in row(agent) } }
                .overlay {
                    if matches.isEmpty && search.isEmpty {
                        ContentUnavailableView("No Agents", systemImage: "tray")
                    } else if matches.isEmpty { ContentUnavailableView.search(text: search) }
                }
                .searchable(text: $search, prompt: "Agents...")
                .navigationTitle("Search").accessibilityIdentifier("search.sheet")
        case .profile:
            AccountPanel()
        case .workspace:
            WorkspacePanel(selection: $selection)
        case .introduction:
            RemoteWelcome {
                demo = true
                showRemote = true
                sheet = .trust
            }
        case .components:
            ComponentBrowser()
        case .customize:
            Form {
                Section("Grouping") { Toggle("Pinned first", isOn: $pinFirst) }
                Section("Show") {
                    Toggle("Workspaces title", isOn: $workspaces)
                    Toggle("Status tiles", isOn: $showTiles)
                    Toggle("Remote Control", isOn: $showRemote)
                    Toggle("Show preview computer", isOn: $demo)
                }
                Section { Text("Messages and attachments stay in memory until you quit.") }
            }.navigationTitle("Customize")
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
    @State private var review = false
    @State private var details = false
    @State private var sideChats = false
    @State private var expanded: PreviewTurn?
    @State private var rename = false
    @State private var proposed = ""
    @AppStorage("accountPanel.preferences.autoScroll") private var autoScroll = true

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
                            if !turn.text.isEmpty {
                                Text(turn.text).lineLimit(12).textSelection(.enabled)
                                if turn.text.count > 450 || turn.text.filter({ $0 == "\n" }).count > 10 {
                                    Button("Show full message") { expanded = turn }
                                        .font(.footnote.weight(.medium)).accessibilityIdentifier("chat.userMessageShowFull")
                                }
                            }
                        }
                        .padding(14).background(Color("BgElevated"), in: RoundedRectangle(cornerRadius: 18))
                        .padding(.leading, 36).id(turn.id)
                        .contextMenu {
                            if !turn.text.isEmpty {
                                Button("Select Text", systemImage: "selection.pin.in.out") { expanded = turn }
                                Button("Copy", systemImage: "doc.on.doc") { UIPasteboard.general.string = turn.text }
                                Button("Add to Plan", systemImage: "list.bullet") {
                                    agent.plan += (agent.plan.isEmpty ? "" : "\n") + "- [ ] " + turn.text
                                }
                                ShareLink(item: turn.text)
                            }
                        }
                    }
                }.padding()
            }
            .onChange(of: agent.turns.count, initial: true) { _, _ in
                if autoScroll, let last = agent.turns.last { proxy.scrollTo(last.id, anchor: .bottom) }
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
        .alert("Rename Agent", isPresented: $rename) {
            TextField("Name", text: $proposed).accessibilityIdentifier("agentMetadata.rename.name")
            Button("Rename") { agent.name = proposed.trimmingCharacters(in: .whitespacesAndNewlines) }
                .accessibilityIdentifier("agentMetadata.rename.confirm")
            Button("Cancel", role: .cancel) {}.accessibilityIdentifier("agentMetadata.rename.cancel")
        }
        .sheet(item: $expanded) { turn in
            NavigationStack {
                ScrollView {
                    Text(turn.text).textSelection(.enabled).frame(maxWidth: .infinity, alignment: .leading).padding()
                }
                .navigationTitle("Message").navigationBarTitleDisplayMode(.inline)
                .toolbar { Button("Done") { expanded = nil }.accessibilityIdentifier("chat.userMessageFullText.done") }
            }.accessibilityIdentifier("chat.userMessageFullText.sheet")
        }
        .sheet(isPresented: $sideChats) { SideChatList(parent: agent) }
        .navigationDestination(isPresented: $details) {
            AgentDetails(title: agent.title, messages: agent.turns.map { $0.text },
                         plan: $agent.plan, followups: $agent.followups)
        }
        .onAppear {
            #if targetEnvironment(simulator) && DEBUG
            switch ProcessInfo.processInfo.environment["RECOVER_CAPTURE"] {
            case "review": review = true
            case "details": details = true
            case "side": sideChats = true
            default: break
            }
            #endif
        }
        .sheet(isPresented: $review) {
            ReviewPanel(attachments: agent.turns.flatMap { $0.attachments })
                .presentationDragIndicator(.visible)
        }
        .toolbar {
            ToolbarItemGroup(placement: .topBarTrailing) {
                Button { review = true } label: {
                    Image(systemName: "doc.text.magnifyingglass")
                }.accessibilityLabel("Review changes")
                Menu {
                    Button("Agent Details", systemImage: "info.circle") { details = true }
                    Button("Side Chats", systemImage: "bubble.left.and.bubble.right") { sideChats = true }
                    Button("Rename Agent", systemImage: "pencil") { proposed = agent.title; rename = true }
                } label: { Image(systemName: "ellipsis") }.accessibilityIdentifier("chat.menu")
            }
        }
    }
}

@MainActor
private struct SideChatList: View {
    @ObservedObject var parent: PreviewAgent
    @Environment(\.dismiss) private var dismiss
    @State private var path: [UUID] = []
    var body: some View {
        NavigationStack(path: $path) {
            List {
                Button {
                    let child = PreviewAgent()
                    child.workspace = parent.workspace
                    child.runtime = parent.runtime
                    parent.sideChats.insert(child, at: 0)
                    path.append(child.id)
                } label: { Label("New Side Chat", systemImage: "plus") }
                    .accessibilityIdentifier("sideChats.new")
                ForEach(parent.sideChats) { child in
                    NavigationLink(child.title, value: child.id)
                }.onDelete { parent.sideChats.remove(atOffsets: $0) }
            }
            .navigationTitle("Side Chats")
            .navigationDestination(for: UUID.self) { id in
                if let child = parent.sideChats.first(where: { $0.id == id }) {
                    CoreConversation(agent: child).id(id)
                }
            }
            .toolbar { Button("Done") { dismiss() } }
        }.accessibilityIdentifier("sideChats.sheet")
    }
}

@MainActor
private struct CoreComposer: View {
    @ObservedObject var agent: PreviewAgent
    @ObservedObject var files: LocalFiles
    let floating: Bool
    let submit: () -> Void
    @State private var context = false
    @State private var voice = false
    @State private var commands = false
    @State private var camera = false
    @State private var markup: LocalAttachment?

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
            if agent.draft.hasSuffix("/") || agent.draft.hasSuffix("@") {
                Button(agent.draft.hasSuffix("/") ? "Skills & Commands" : "Mention a file") {
                    if agent.draft.hasSuffix("/") { commands = true } else { context = true }
                }.font(.subheadline)
            }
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
                Button { commands = true } label: {
                    Image(systemName: "command").frame(width: 32, height: 38)
                }.accessibilityLabel("Skills & Commands")
                Spacer()
                Text("Local preview").font(.caption2).foregroundStyle(.secondary)
                Button { voice = true } label: { Image(systemName: "mic").frame(width: 32, height: 38) }
                    .accessibilityIdentifier("composer.recordButton")
                Button(action: submit) {
                    CoreIcon.arrowUp.image(20).foregroundStyle(Color(uiColor: .systemBackground))
                        .frame(width: 38, height: 38).background(Color.primary, in: Circle())
                }
                .disabled(!canSubmit).opacity(canSubmit ? 1 : 0.3)
                .accessibilityLabel("Add local message").accessibilityIdentifier("composer.sendButton")
            }
            ComposerControls(mode: $agent.mode, model: $agent.model, runtime: $agent.runtime)
        }
        .padding(12).background(Color("BgElevated"), in: RoundedRectangle(cornerRadius: 26))
        .overlay { RoundedRectangle(cornerRadius: 26).stroke(.quaternary, lineWidth: 0.5) }
        .shadow(color: .black.opacity(0.07), radius: 12, y: 3)
        .padding(.horizontal, 12).padding(.vertical, 8)
        .quickLookPreview($files.previewURL)
        .sheet(isPresented: $context) {
            NavigationStack {
                List(Projection.actions, id: \.index) { action in
                    if action.key == "mcpServer" {
                        NavigationLink {
                            ContentUnavailableView("No MCP Servers", systemImage: "server.rack",
                                description: Text("Connect a computer to view its available tools."))
                                .navigationTitle("MCP Servers")
                        } label: {
                            HStack(spacing: 14) {
                                Text(verbatim: action.glyph).font(.custom("CursorIcons16-Regular", size: 20))
                                    .accessibilityHidden(true)
                                Text("MCP Servers")
                            }
                        }
                    } else {
                    Button {
                        if action.key == "camera" { camera = true } else { files.choose(action.key) }
                    } label: {
                        HStack(spacing: 14) {
                            Text(verbatim: action.glyph).font(.custom("CursorIcons16-Regular", size: 20))
                                .accessibilityHidden(true)
                            Text(action.title)
                        }
                    }.disabled(action.key == "camera" && !UIImagePickerController.isSourceTypeAvailable(.camera))
                    }
                }
                .navigationTitle("Context").navigationBarTitleDisplayMode(.inline)
                .toolbar { Button("Close") { context = false }.accessibilityIdentifier("contextSheet.close") }
            }
            .fullScreenCover(isPresented: $camera) {
                LocalCamera { image in
                    camera = false
                    if let image { files.paste([image]); context = false }
                }.ignoresSafeArea()
            }
            .modifier(AttachmentPickerAdapter(files: files)).presentationBackground(Color("BgChrome")).presentationDetents([.medium, .large])
        }
        .onAppear {
            #if targetEnvironment(simulator) && DEBUG
            switch ProcessInfo.processInfo.environment["RECOVER_CAPTURE"] {
            case "voice": voice = true
            case "context": context = true
            case "commands": commands = true
            default: break
            }
            #endif
        }
        .sheet(item: $markup) { item in
            if let source = UIImage(contentsOfFile: item.url.path) {
                MarkupView(source: source) { png in
                    if let replacement = try? LocalAttachment(png: png) {
                        files.append(replacement)
                        files.remove(item)
                    }
                }
            } else {
                ContentUnavailableView("Unable to open image", systemImage: "photo")
            }
        }
        .sheet(isPresented: $voice) { VoicePanel(draft: $agent.draft) }
        .sheet(isPresented: $commands) { CommandPicker(draft: $agent.draft) }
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
                        .contextMenu {
                            if item.isImage { Button("Markup", systemImage: "pencil.tip") { markup = item } }
                            ShareLink(item: item.url)
                        }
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
