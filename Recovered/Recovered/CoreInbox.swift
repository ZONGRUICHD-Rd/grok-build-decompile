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
    var group: AgentGroup = .read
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
    case all, status(AgentGroup), project(String), workspace(String), pinned, archived, computer, chat(UUID), remoteChat(String)
}

private enum CoreSheet: String, Identifiable {
    case search, profile, trust, login, workspace, newWorkspace, newProject, customize, introduction, components
    var id: String { rawValue }
}

@MainActor
struct CoreInbox: View {
    @StateObject private var remote = RemoteControlService.shared
    @State private var path: [CoreRoute] = []
    @State private var agents: [PreviewAgent] = InboxContent.initialAgents()
    @State private var folded: Set<AgentGroup> = []
    @State private var groupFilter: AgentGroup?
    @State private var refreshing = false
    @AppStorage("cursorIOS.workspacePanel.workspaces.v1") private var workspaceData = ""
    private var directory: InboxDirectory { InboxDirectory(data: workspaceData) }
    @State private var pinned: Set<UUID> = []
    @State private var archived: Set<UUID> = []
    @State private var editing: PreviewAgent?
    @State private var newName = ""
    @AppStorage("cursorIOS.workspacePanel.selection.v1") private var selectionID = ""
    private var workspaceTitle: String { WorkspacePanel.displayName(selectionID) }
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
        .task { await remote.refresh() }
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
        case "dark", "all-agents", "agents":
            agents = InboxContent.previewAgents()
            if state == "all-agents" { path = [.all] }
        case "conversation", "review", "details", "side":
            let agent = PreviewAgent()
            agent.draft = "Review the changes to the SwiftUI layout and summarize the remaining work."
            agent.submit()
            agent.plan = "- [x] Inspect the layout\n- [ ] Check the changes"
            agents = [agent]
            path = [.chat(agent.id)]
        case "computer": demo = true; path = [.computer]
        case "trust": sheet = .trust
        default: break
        }
        #endif
    }

    private var mainStack: some View {
        NavigationStack(path: $path) {
            inboxPage
            .navigationDestination(for: CoreRoute.self) { route in
                switch route {
                case .all: agentsPage(active, title: "All Agents")
                case .status(let status): agentsPage(active.filter { $0.group == status }, title: status.title)
                case .project(let name): agentsPage(active.filter { $0.workspace == name }, title: name)
                case .workspace(let name): agentsPage(active.filter { $0.workspace == name || (name == "No Repo" && $0.workspace.isEmpty) }, title: name)
                case .archived: agentList(agents.filter { archived.contains($0.id) }, title: "Archived")
                case .pinned: agentList(active.filter { pinned.contains($0.id) }, title: "Pinned")
                case .computer: computer
                case .chat(let id):
                    if let agent = agents.first(where: { $0.id == id }) {
                        CoreConversation(agent: agent).id(id)
                    }
                case .remoteChat(let id):
                    if let session = remote.sessions.first(where: { $0.id == id }) {
                        RemoteSessionConversation(session: session, service: remote)
                    } else {
                        ContentUnavailableView("Session Unavailable", systemImage: "network.slash")
                    }
                }
            }
            .alert("Rename Agent", isPresented: Binding(get: { editing != nil }, set: { if !$0 { editing = nil } })) {
                TextField("Name", text: $newName)
                Button("Rename") { editing?.name = newName.trimmingCharacters(in: .whitespacesAndNewlines) }
                Button("Cancel", role: .cancel) {}
            }
            .sheet(item: $sheet) { selection in
                if selection == .newProject || selection == .newWorkspace {
                    InboxEditor(project: selection == .newProject, data: $workspaceData, selection: $selectionID)
                } else {
                NavigationStack {
                    sheetBody(selection)
                        .toolbar {
                            ToolbarItem(placement: .confirmationAction) {
                                Button("Done") { sheet = nil }
                            }
                        }
                }
                }
            }
        }.tint(Color.primary)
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
        if remote.isAuthenticated {
            RemoteComputerView(service: remote)
        } else {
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
            WorkspacePanel(selection: $selectionID)
        case .newProject, .newWorkspace: EmptyView()
        case .introduction:
            RemoteWelcome {
                showRemote = true
                sheet = .login
            }
        case .login:
            RemoteLoginView(service: remote) { sheet = nil }
        case .components:
            ComponentBrowser()
        case .customize:
            Form {
                Section("Grouping") {
                    Picker("Status", selection: $groupFilter) {
                        Text("All Agents").tag(AgentGroup?.none)
                        ForEach(AgentGroup.allCases, id: \.self) { status in
                            Text(status.title).tag(Optional(status))
                        }
                    }
                    Toggle("Pinned first", isOn: $pinFirst)
                }
                Section("Show") {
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
    var submitOverride: (() -> Void)?
    @State private var preview: URL?
    @State private var review = false
    @State private var details = false
    @State private var sideChats = false
    @State private var expanded: PreviewTurn?
    @State private var rename = false
    @State private var proposed = ""
    @AppStorage("accountPanel.preferences.autoScroll") private var autoScroll = true

    init(agent: PreviewAgent, submitOverride: (() -> Void)? = nil) {
        _agent = ObservedObject(wrappedValue: agent)
        self.submitOverride = submitOverride
    }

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
            CoreComposer(agent: agent, floating: false) { submitOverride?() ?? agent.submit() }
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

private struct RemoteLoginView: View {
    @ObservedObject var service: RemoteControlService
    let onDone: () -> Void
    @State private var serverURL = "https://aga.zongtech.xyz"
    @State private var email = ""
    @State private var password = ""
    @State private var signingIn = false

    var body: some View {
        Form {
            Section("Agents Anywhere") {
                TextField("Server URL", text: $serverURL)
                    .textInputAutocapitalization(.never)
                    .keyboardType(.URL)
                    .autocorrectionDisabled()
                TextField("Email", text: $email)
                    .textInputAutocapitalization(.never)
                    .keyboardType(.emailAddress)
                    .autocorrectionDisabled()
                SecureField("Password", text: $password)
            }
            Section {
                Button {
                    signingIn = true
                    Task {
                        let success = await service.login(serverURL: serverURL, email: email, password: password)
                        signingIn = false
                        if success { onDone() }
                    }
                } label: {
                    HStack {
                        Text("Connect to Computer")
                        Spacer()
                        if signingIn { ProgressView() }
                    }
                }
                .disabled(signingIn || email.isEmpty || password.isEmpty)
            }
            if let error = service.lastError {
                Section { Text(error).foregroundStyle(.red) }
            }
            Section {
                Text("The phone connects to the Agents Anywhere relay. Model execution remains on the paired computer.")
                    .font(.footnote).foregroundStyle(.secondary)
            }
        }
        .navigationTitle("Pair with Your Computer")
        .onAppear { serverURL = service.baseURL }
    }
}

private struct RemoteComputerView: View {
    @ObservedObject var service: RemoteControlService

    private var activeConnector: RemoteConnector? {
        service.connectors.first { $0.status == "online" } ?? service.connectors.first
    }

    var body: some View {
        Group {
            if let connector = activeConnector {
                List {
                    Section {
                        HStack(spacing: 12) {
                            Image(systemName: "laptopcomputer")
                            VStack(alignment: .leading, spacing: 3) {
                                Text(connector.name)
                                Text(connector.status == "online" ? "Online" : "Offline")
                                    .font(.caption).foregroundStyle(.secondary)
                            }
                            Spacer()
                            Circle().fill(connector.status == "online" ? .green : .secondary).frame(width: 8, height: 8)
                        }
                    }
                    Section("Agents") {
                        ForEach(service.sessions.filter { $0.connectorID == connector.id }) { session in
                            NavigationLink(value: CoreRoute.remoteChat(session.id)) {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(session.title).lineLimit(1)
                                    Text("\(session.runtime) · \(session.status)")
                                        .font(.caption).foregroundStyle(.secondary)
                                }
                            }
                        }
                    }
                }
                .overlay {
                    if service.sessions.filter({ $0.connectorID == connector.id }).isEmpty {
                        ContentUnavailableView("No Agents", systemImage: "bubble.left")
                    }
                }
            } else {
                ContentUnavailableView("No Computers Yet", systemImage: "laptopcomputer")
            }
        }
        .navigationTitle(activeConnector?.name ?? "Remote Control")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button { Task { await service.refresh() } } label: { Image(systemName: "arrow.clockwise") }
                    .accessibilityIdentifier("remoteControl.sessions.retry")
            }
            ToolbarItem(placement: .topBarTrailing) {
                Button("Sign Out") { service.logout() }
            }
        }
        .task { await service.refresh() }
        .accessibilityIdentifier("remoteControl.sessions.list")
    }
}

private struct RemoteSessionConversation: View {
    let session: RemoteSession
    @ObservedObject var service: RemoteControlService
    @StateObject private var agent: PreviewAgent
    @State private var loading = false
    @State private var error: String?

    init(session: RemoteSession, service: RemoteControlService) {
        self.session = session
        self.service = service
        let preview = PreviewAgent()
        preview.name = session.title
        preview.workspace = session.cwd
        _agent = StateObject(wrappedValue: preview)
    }

    var body: some View {
        CoreConversation(agent: agent) {
            let text = agent.draft.trimmingCharacters(in: .whitespacesAndNewlines)
            guard !text.isEmpty else { return }
            agent.submit()
            Task {
                do {
                    try await service.sendMessage(sessionID: session.id, content: text)
                    await loadTimeline()
                } catch let caught { error = caught.localizedDescription }
            }
        }
        .task { await loadTimeline() }
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button { Task { try? await service.interrupt(sessionID: session.id) } } label: {
                    Image(systemName: "stop.circle")
                }
            }
            ToolbarItem(placement: .topBarTrailing) {
                Button("Take Over") { Task { try? await service.setTakeover(sessionID: session.id, enabled: true) } }
            }
        }
        .alert("Remote Control Error", isPresented: Binding(get: { error != nil }, set: { if !$0 { error = nil } })) {
            Button("OK", role: .cancel) {}
        } message: { Text(error ?? "") }
    }

    private func loadTimeline() async {
        guard !loading else { return }
        loading = true
        defer { loading = false }
        if let timeline = try? await service.timeline(for: session.id) {
            agent.turns = timeline.map { PreviewTurn(text: $0.text, attachments: []) }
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
    var showWaveform = false
    @FocusState private var focused: Bool
    @State private var editing = false
    @State private var callNotice = false
    @Environment(\.colorScheme) private var palette
    let submit: () -> Void
    @State private var context = false
    @State private var voice = false
    @State private var commands = false
    @State private var camera = false
    @State private var markup: LocalAttachment?

    init(agent: PreviewAgent, floating: Bool, showWaveform: Bool = false, submit: @escaping () -> Void) {
        self.agent = agent
        self.files = agent.files
        self.floating = floating
        self.showWaveform = showWaveform
        self.submit = submit
    }

    private var canSubmit: Bool {
        !agent.draft.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty || !files.items.isEmpty
    }

    private var compact: Bool {
        floating && !editing && files.items.isEmpty && agent.draft.isEmpty
    }

    var body: some View {
        Group {
            if compact { restingBar } else { editor }
        }
        .onChange(of: focused) { _, value in
            if !value && agent.draft.isEmpty { editing = false }
        }
        .alert("Computer Unavailable", isPresented: $callNotice) { Button("OK") {} }
        .quickLookPreview($files.previewURL)
        .sheet(isPresented: $context) { contextPicker }
        .sheet(isPresented: $voice) { VoicePanel(draft: $agent.draft) }
        .sheet(isPresented: $commands) { CommandPicker(draft: $agent.draft) }
        .modifier(ComposerMarkup(files: files, markup: $markup))
        .onAppear {
            #if targetEnvironment(simulator) && DEBUG
            switch ProcessInfo.processInfo.environment["RECOVER_CAPTURE"] {
            case "voice": voice = true
            case "context": context = true
            case "commands": commands = true
            case "model", "runtime", "usage", "expanded": editing = true
            default: break
            }
            #endif
        }
    }

    private var restingBar: some View {
        HStack(spacing: 8) {
            Button { context = true } label: {
                CoreIcon.add.image(15).frame(width: 36, height: 36).background(.primary.opacity(0.085), in: Circle())
            }.accessibilityLabel("Add context").accessibilityIdentifier("composer.addContextButton")
            Button {
                editing = true
                DispatchQueue.main.async { focused = true }
            } label: {
                Text("Plan, ask, build...").font(InboxStyle.face(14)).tracking(0.14)
                    .foregroundStyle(palette == .dark ? Color(white: 121.0 / 255) : Color("TextQuaternary"))
                    .lineLimit(1).frame(maxWidth: .infinity, minHeight: 36, alignment: .leading).contentShape(Rectangle())
            }.accessibilityIdentifier("composer.restingTapTarget")
            Button { voice = true } label: {
                Image(systemName: "mic.fill").font(.system(size: 17, weight: .regular)).frame(width: 36, height: 36)
                    .background(.primary.opacity(0.085), in: Circle())
            }.accessibilityLabel("Dictate").accessibilityIdentifier("composer.recordButton")
            if showWaveform {
                Button { callNotice = true } label: {
                    CoreIcon.waveform.image(16).foregroundStyle(Color("BgChrome"))
                        .frame(width: 36, height: 36).background(Color("TextPrimary"), in: Circle())
                }.accessibilityLabel("Voice call").accessibilityIdentifier("composer.voiceCallButton")
            }
        }
        .buttonStyle(.plain).foregroundStyle(Color("TextSecondary"))
        .padding(10).modifier(InboxGlass(shape: Capsule(), interactive: false)).padding(.horizontal, 12)
    }

    private var editor: some View {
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
                    .focused($focused)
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
    }

    private var contextPicker: some View {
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

@MainActor
private struct ComposerMarkup: ViewModifier {
    @ObservedObject var files: LocalFiles
    @Binding var markup: LocalAttachment?
    func body(content: Content) -> some View {
        content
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
    }
}

// 39475 · InboxView.workspaceList / InboxStatusTileGrid / AgentSection.
// Measurements use points at the 402 × 874 reference size, excluding the system status bar.
// The reference has a #333333 resting surface over #141414. Keep the native
// material below the measured dark tint. The light variant follows the OS.
private struct InboxGlass<S: InsettableShape>: ViewModifier {
    let shape: S
    let interactive: Bool
    @Environment(\.colorScheme) private var scheme
    func body(content: Content) -> some View {
        content
            .background {
                if scheme == .dark {
                    shape.fill(LinearGradient(stops: [
                        .init(color: .white.opacity(0.19), location: 0),
                        .init(color: .white.opacity(0.118), location: 0.09),
                        .init(color: .white.opacity(0.118), location: 0.91),
                        .init(color: .white.opacity(0.16), location: 1)
                    ], startPoint: .top, endPoint: .bottom))
                    .overlay {
                        shape.strokeBorder(LinearGradient(colors: [
                            .white.opacity(0.23), .white.opacity(0.03), .white.opacity(0.12)
                        ], startPoint: .top, endPoint: .bottom), lineWidth: 0.6)
                    }
                }
            }
            .glassEffect(.regular.interactive(interactive), in: shape)
    }
}

private enum AgentGroup: String, CaseIterable, Hashable {
    case attention, working, review, read
    var title: String {
        switch self {
        case .attention: "Needs Attention"
        case .working: "Working"
        case .review: "In Review"
        case .read: "Read"
        }
    }
    var section: String { self == .review ? "Open PR" : title }
}

private enum InboxStyle {
    static func face(_ size: CGFloat) -> Font {
        .custom("CursorGothic-Bold", size: size, relativeTo: .body)
    }
}

private struct InboxContent: Decodable {
    let project: String
    let open: [String]
    let read: [String]
    static let bundled: Self? = {
        guard let url = Bundle.main.url(forResource: "InboxContent", withExtension: "json"),
              let data = try? Data(contentsOf: url) else { return nil }
        return try? JSONDecoder().decode(Self.self, from: data)
    }()
    @MainActor func agents() -> [PreviewAgent] {
        [(AgentGroup.review, open), (.read, read)].flatMap { group, names in
            names.map { name in
                let item = PreviewAgent()
                item.name = name
                item.workspace = project
                item.group = group
                return item
            }
        }
    }
    @MainActor static func initialAgents() -> [PreviewAgent] { bundled?.agents() ?? [] }
    #if targetEnvironment(simulator) && DEBUG
    @MainActor static func previewAgents() -> [PreviewAgent] {
        // Neutral simulator fixtures only. Do not send account-specific text to CI.
        Self(project: "Cursor", open: ["Workspace firmware update"], read: ["Review workspace files", "Cloud computer support"]).agents()
    }
    #endif
}

@MainActor
private extension CoreInbox {
    var homeProjects: [String] {
        var result = directory.projects
        var fixture = InboxContent.bundled?.project
        #if targetEnvironment(simulator) && DEBUG
        if let name = ProcessInfo.processInfo.environment["RECOVER_CAPTURE"], ["dark","agents","all-agents"].contains(name) {
            fixture = "Cursor"
        }
        #endif
        if let fixture, !result.contains(fixture) { result.insert(fixture, at: 0) }
        return result
    }

    func chromeButton<V: View>(_ label: String, _ id: String, action: @escaping () -> Void,
                               @ViewBuilder icon: () -> V) -> some View {
        Button(action: action) {
            icon().frame(width: 44, height: 44).contentShape(Circle())
        }.buttonStyle(.plain).foregroundStyle(Color.primary)
            .modifier(InboxGlass(shape: Circle(), interactive: true))
            .accessibilityLabel(label).accessibilityIdentifier(id)
    }

    func header(_ title: String, home: Bool) -> some View {
        VStack(alignment: .leading, spacing: 24) {
            HStack(spacing: 12) {
                if home {
                    chromeButton("Profile", "inbox.toolbar.profile", action: { sheet = .profile }) {
                        if let url = Bundle.main.url(forResource: "ProfilePhoto", withExtension: "png"),
                           let image = UIImage(contentsOfFile: url.path) {
                            Image(uiImage: image).resizable().scaledToFill().frame(width: 36, height: 36).clipShape(Circle())
                        } else { CoreIcon.account.image(22) }
                    }
                    .contextMenu {
                        Button("Archived", systemImage: "archivebox") { path.append(.archived) }
                        Button("Pinned", systemImage: "pin") { path.append(.pinned) }
                    }
                } else {
                    chromeButton("Back", "agents.back", action: { if !path.isEmpty { path.removeLast() } }) {
                        Image(systemName: "chevron.left").font(.system(size: 21, weight: .heavy))
                    }
                }
                Spacer()
                chromeButton("Search", "inbox.toolbar.search", action: { search = ""; sheet = .search }) {
                    CoreIcon.search.image(22)
                }
                if home {
                    chromeButton("Add Workspace", "inbox.toolbar.addRepo", action: { sheet = .newWorkspace }) {
                        CoreIcon.folderPlus.image(22)
                    }.contextMenu { Button("Workspaces") { sheet = .workspace } }
                } else {
                    chromeButton("Filter", "inbox.toolbar.filter", action: { sheet = .customize }) {
                        CoreIcon.listFilter.image(22)
                    }
                }
            }
            Text(title).font(InboxStyle.face(19)).lineLimit(1).frame(minHeight: 26)
                .foregroundStyle(Color("TextPrimary")).padding(.horizontal, 4)
                .accessibilityAddTraits(.isHeader)
        }.padding(.horizontal, 16)
    }

    func floatingInput(home: Bool, target: String = "") -> some View {
        CoreComposer(agent: fresh, floating: true, showWaveform: home) {
            fresh.workspace = target.isEmpty ? workspaceTitle : target
            fresh.submit()
            guard !fresh.turns.isEmpty else { return }
            let agent = fresh
            fresh = PreviewAgent()
            agents.insert(agent, at: 0)
            path.append(.chat(agent.id))
        }.id(fresh.id)
    }

    var inboxPage: some View {
        VStack(spacing: 0) {
            header("Inbox", home: true)
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    if showTiles {
                        statusGrid.padding(.horizontal, 16).padding(.bottom, 32)
                    }
                    directorySections.padding(.horizontal, 20)
                }.padding(.top, 27).padding(.bottom, 20)
            }.scrollIndicators(.hidden)
        }
        .background(Color("BgChrome").ignoresSafeArea())
        .toolbar(.hidden, for: .navigationBar)
        .safeAreaInset(edge: .bottom, spacing: 0) { floatingInput(home: true) }
    }

    var statusGrid: some View {
        VStack(spacing: 12) {
            HStack(spacing: 12) {
                statusTile(nil, icon: .agentsSwarm, color: "IconBrand")
                statusTile(.attention, icon: .bellDot, color: "IconYellow")
            }
            HStack(spacing: 12) {
                statusTile(.working, icon: .clock, color: "BgAccent")
                statusTile(.review, icon: .review, color: "IconMagenta")
            }
        }.accessibilityElement(children: .contain).accessibilityIdentifier("inbox.statusTiles")
    }

    func statusTile(_ group: AgentGroup?, icon: CoreIcon, color: String) -> some View {
        let shape = RoundedRectangle(cornerRadius: 18, style: .continuous)
        return NavigationLink(value: group.map(CoreRoute.status) ?? .all) {
            VStack(alignment: .leading, spacing: 8) {
                if group == .working {
                    ZStack {
                        ForEach(0..<5, id: \.self) { index in
                            Circle().fill(Color("BgAccent").opacity(index == 0 ? 1 : 0.33))
                                .frame(width: 5, height: 5)
                                .offset(x: CGFloat([0, 7, 0, -7, 0][index]), y: CGFloat([0, 0, 7, 0, -7][index]))
                        }
                    }.frame(width: 19, height: 20).offset(y: -1)
                } else {
                    icon.image(18).foregroundStyle(Color(color)).frame(width: 18, height: 20)
                }
                HStack(spacing: 6) {
                    Text(group?.title ?? "All Agents").foregroundStyle(Color("TextPrimary"))
                    if let group {
                        Text(String(active.filter { $0.group == group }.count)).foregroundStyle(Color("TextQuaternary"))
                    }
                }.font(InboxStyle.face(13)).tracking(0.08).frame(minHeight: 18)
            }
            .padding(.horizontal, 13).padding(.bottom, 11.5).padding(.top, 12)
            .frame(maxWidth: .infinity, minHeight: 108, alignment: .bottomLeading)
            .background(Color("BgElevated"), in: shape)
            .overlay { shape.strokeBorder(Color("BorderTertiary"), lineWidth: 0.5) }
            .contentShape(shape)
        }.buttonStyle(.plain)
            .accessibilityIdentifier("inbox.statusTile." + (group?.rawValue ?? "all"))
    }

    func heading(_ text: String, icon: CoreIcon? = nil, action: @escaping () -> Void = {}) -> some View {
        HStack(spacing: 8) {
            Text(text).font(InboxStyle.face(12)).tracking(0.12).foregroundStyle(Color("TextTertiary")).offset(y: -0.5)
            Spacer()
            if let icon {
                Button(action: action) {
                    icon.image(12).foregroundStyle(Color("IconTertiary")).frame(width: 28, height: 20)
                }.buttonStyle(.plain).accessibilityLabel(text == "Projects" ? "New Project" : "Refresh computers")
            }
        }.frame(minHeight: 20)
    }

    func directoryLabel(_ text: String, icon: CoreIcon, link: Bool, divider: Bool = true) -> some View {
        HStack(spacing: 12) {
            icon.image(18).frame(width: 18).offset(x: 1).foregroundStyle(Color(link ? "IconSecondary" : "IconTertiary"))
            Text(text).font(InboxStyle.face(13)).tracking(0.08).lineLimit(1).foregroundStyle(Color(link ? "TextPrimary" : "TextSecondary"))
            Spacer(minLength: 6)
            if link { CoreIcon.chevronRight.image(15).foregroundStyle(Color("IconTertiary")).frame(width: 16) }
        }.frame(minHeight: 52).contentShape(Rectangle()).overlay(alignment: .bottom) {
            if divider { Rectangle().fill(Color("BorderTertiary")).frame(height: 0.5).padding(.leading, 34) }
        }
    }

    var directorySections: some View {
        VStack(spacing: 0) {
            heading("Projects", icon: .folderPlus) { sheet = .newProject }
                .accessibilityIdentifier("inbox.section.projects.header").padding(.bottom, 4)
            ForEach(homeProjects, id: \.self) { name in
                NavigationLink(value: CoreRoute.project(name)) { directoryLabel(name, icon: .agent, link: true) }
            }
            Button { sheet = .newProject } label: { directoryLabel("New Project", icon: .add, link: false) }
                .accessibilityIdentifier("inbox.newProject")
            heading("Workspaces").padding(.top, 26)
            VStack(spacing: 0) {
                ForEach(directory.names, id: \.self) { name in
                    NavigationLink(value: CoreRoute.workspace(name)) { directoryLabel(name, icon: .home, link: true) }
                        .contextMenu { Button("Workspaces") { sheet = .workspace } }
                }
                Button { sheet = .newWorkspace } label: {
                    directoryLabel("Add Workspace", icon: .folderPlus, link: false, divider: false)
                }.accessibilityIdentifier("inbox.addWorkspace")
            }.padding(.top, -3)
            if showRemote {
                heading("Remote Control", icon: .refresh) {
                    guard !refreshing else { return }
                    refreshing = true
                    Task {
                        try? await Task.sleep(for: .milliseconds(400))
                        refreshing = false
                    }
                }.padding(.top, 25).accessibilityIdentifier("inbox.remoteControlSectionHeader")
                if refreshing {
                    ProgressView().frame(height: 52).accessibilityIdentifier("inbox.remoteControl.loading")
                } else if remote.isAuthenticated, let connector = remote.connectors.first {
                    NavigationLink(value: CoreRoute.computer) {
                        directoryLabel(connector.name, icon: .deviceDesktop, link: true)
                    }
                } else if demo {
                    NavigationLink(value: CoreRoute.computer) {
                        directoryLabel("Preview Mac", icon: .deviceDesktop, link: true)
                    }
                } else {
                    Button { sheet = .introduction } label: {
                        directoryLabel("No Computers Yet", icon: .deviceDesktop, link: true)
                    }.accessibilityIdentifier("inbox.remoteControl.noDevices")
                }
            }
        }.buttonStyle(.plain)
    }

    func agentsPage(_ items: [PreviewAgent], title: String) -> some View {
        let groups = AgentGroup.allCases.filter { group in
            (groupFilter == nil || groupFilter == group) && items.contains { $0.group == group }
        }
        return VStack(spacing: 0) {
            header(title, home: false)
            ScrollView {
                VStack(spacing: 32) {
                    ForEach(groups, id: \.self) { group in
                        VStack(spacing: 1) {
                            Button {
                                if !folded.insert(group).inserted { folded.remove(group) }
                            } label: {
                                HStack(spacing: 6) {
                                    Text(group.section).font(InboxStyle.face(12))
                                    CoreIcon.chevronDown.image(10).rotationEffect(.degrees(folded.contains(group) ? -90 : 0))
                                    Spacer()
                                }.frame(minHeight: 20).foregroundStyle(Color("TextTertiary")).contentShape(Rectangle())
                            }
                            if !folded.contains(group) {
                                VStack(spacing: 0) {
                                    ForEach(items.filter { $0.group == group }) { agent in
                                        agentCell(agent)
                                    }
                                }
                            }
                        }
                    }
                    if groups.isEmpty {
                        Text(groupFilter == nil ? "No Agents" : "No Matching Agents")
                            .font(InboxStyle.face(13)).foregroundStyle(Color("TextTertiary"))
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                }.buttonStyle(.plain).padding(.horizontal, 20).padding(.top, 24)
            }.scrollIndicators(.hidden)
        }.background(Color("BgChrome").ignoresSafeArea())
            .toolbar(.hidden, for: .navigationBar)
            .safeAreaInset(edge: .bottom, spacing: 0) {
                floatingInput(home: false, target: (directory.names + homeProjects).contains(title) ? title : "")
            }
    }

    func agentCell(_ agent: PreviewAgent) -> some View {
        Button { path.append(.chat(agent.id)) } label: {
            HStack(alignment: .top, spacing: 10) {
                Circle().fill(Color("BorderTertiary")).frame(width: 9, height: 9).frame(width: 22, height: 18)
                VStack(alignment: .leading, spacing: 4) {
                    Text(agent.title).font(InboxStyle.face(13)).tracking(0.06).foregroundStyle(Color("TextPrimary")).lineLimit(1)
                        .frame(minHeight: 18)
                    if agent.group == .review {
                        HStack(spacing: 6) {
                            CoreIcon.gitPullRequest.image(12).foregroundStyle(Color("IconGreen"))
                            Text("Open").font(InboxStyle.face(12)).foregroundStyle(Color("TextTertiary"))
                        }.frame(minHeight: 16)
                    } else {
                        Text("No Changes").font(InboxStyle.face(12)).tracking(0.12).foregroundStyle(Color("TextQuaternary"))
                            .frame(minHeight: 16)
                    }
                }
                Spacer(minLength: 0)
            }.padding(.top, 3).frame(minHeight: 70.5).contentShape(Rectangle())
                .overlay(alignment: .bottom) {
                    Rectangle().fill(Color("BorderTertiary")).frame(height: 0.5).padding(.leading, 32)
                }
        }.contextMenu {
            Button("Rename Agent", systemImage: "pencil") { newName = agent.title; editing = agent }
            Button(pinned.contains(agent.id) ? "Unpin" : "Pin", systemImage: "pin") {
                if !pinned.insert(agent.id).inserted { pinned.remove(agent.id) }
            }
            Button("Archive", systemImage: "archivebox") { pinned.remove(agent.id); archived.insert(agent.id) }
        }
    }
}
