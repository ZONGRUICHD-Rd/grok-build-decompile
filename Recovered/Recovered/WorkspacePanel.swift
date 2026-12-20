import SwiftUI
import Foundation

private enum WPFTheme {
    static let chrome = Color("BgChrome")
    static let elevated = Color("BgElevated")
    static let tertiary = Color("BgTertiary")
    static let quaternary = Color("BgQuaternary")
    static let border = Color("BorderTertiary")
    static let textPrimary = Color("TextPrimary")
    static let textSecondary = Color("TextSecondary")
    static let textTertiary = Color("TextTertiary")
    static let iconPrimary = Color("IconPrimary")
    static let iconSecondary = Color("IconSecondary")
    static let iconAccent = Color("IconAccent")
    static let accent = Color("BgAccent")
    static let invertedText = Color("TextInverted")
    static let danger = Color("TextDanger")
}

private enum WPFRepositoryProvider: String, CaseIterable, Codable, Identifiable {
    case git = "Git"
    case github = "GitHub"
    case other = "Other"

    var id: String { rawValue }

    var symbolName: String {
        switch self {
        case .git: return "arrow.triangle.branch"
        case .github: return "chevron.left.forwardslash.chevron.right"
        case .other: return "externaldrive"
        }
    }
}

private struct WPFRepositoryDetails: Codable, Hashable {
    var provider: WPFRepositoryProvider
    var name: String
    var remoteURL: String
    var defaultBranch: String
}

private struct WPFProject: Identifiable, Codable, Hashable {
    var id: UUID
    var name: String
    var localPath: String
    var repository: WPFRepositoryDetails?

    init(
        id: UUID = UUID(),
        name: String,
        localPath: String = "",
        repository: WPFRepositoryDetails? = nil
    ) {
        self.id = id
        self.name = name
        self.localPath = localPath
        self.repository = repository
    }
}

private struct WPFWorkspace: Identifiable, Codable, Hashable {
    var id: UUID
    var name: String
    var folderPath: String
    var projects: [WPFProject]

    init(
        id: UUID = UUID(),
        name: String,
        folderPath: String,
        projects: [WPFProject] = []
    ) {
        self.id = id
        self.name = name
        self.folderPath = folderPath
        self.projects = projects
    }

    var repositoryCount: Int {
        projects.reduce(into: 0) { count, project in
            if project.repository != nil { count += 1 }
        }
    }
}

private enum WPFWorkspaceFilter: String, CaseIterable, Identifiable {
    case all
    case withRepositories
    case withoutRepositories

    var id: String { rawValue }

    var title: String {
        switch self {
        case .all: return "Show All"
        case .withRepositories: return "With Repositories"
        case .withoutRepositories: return "Without Repositories"
        }
    }

    var symbolName: String {
        switch self {
        case .all: return "square.stack.3d.up"
        case .withRepositories: return "arrow.triangle.branch"
        case .withoutRepositories: return "folder"
        }
    }
}

private struct WPFWorkspaceEditorContext: Identifiable {
    let id = UUID()
    let workspace: WPFWorkspace?
}

private struct WPFProjectEditorContext: Identifiable {
    let id = UUID()
    let workspaceID: UUID
    let project: WPFProject?
    let allowsWorkspaceSelection: Bool
}

private struct WPFRemovalRequest {
    enum Target {
        case workspace(WPFWorkspace)
        case project(workspaceID: UUID, WPFProject)
    }

    let target: Target

    var title: String {
        switch target {
        case .workspace(let workspace):
            return "Remove “\(workspace.name)”?"
        case .project(_, let project):
            return "Remove “\(project.name)”?"
        }
    }

    var message: String {
        switch target {
        case .workspace:
            return "This removes the workspace and its project details from this device."
        case .project:
            return "This removes the project and its repository details from this workspace."
        }
    }
}

@MainActor
struct WorkspacePanel: View {
    @Binding var selection: String

    @AppStorage("cursorIOS.workspacePanel.workspaces.v1") private var storedWorkspaces = ""
    @AppStorage("cursorIOS.workspacePanel.selection.v1") private var storedSelection = ""

    @State private var workspaces: [WPFWorkspace] = []
    @State private var searchText = ""
    @State private var filter: WPFWorkspaceFilter = .all
    @State private var didLoad = false
    @State private var workspaceEditor: WPFWorkspaceEditorContext?
    @State private var showFilter = false
    @State private var pendingRemoval: WPFRemovalRequest?

    static func displayName(_ id: String) -> String {
        guard let stored = UserDefaults.standard.string(forKey: "cursorIOS.workspacePanel.workspaces.v1"),
              let values = try? JSONDecoder().decode([WPFWorkspace].self, from: Data(stored.utf8)) else { return "" }
        return values.first { $0.id.uuidString == id }?.name ?? ""
    }

    init(selection: Binding<String>) {
        self._selection = selection
    }

    var body: some View {
        List {
            if workspaces.isEmpty {
                emptyWorkspaceRow
            } else {
                selectionRow

                if filteredWorkspaces.isEmpty {
                    noMatchesRow
                } else {
                    ForEach(filteredWorkspaces) { workspace in
                        workspaceRow(workspace)
                    }
                }
            }

            footerRow
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
        .background(WPFTheme.chrome)
        .environment(\.defaultMinListRowHeight, 1)
        .navigationTitle("Workspaces")
        .searchable(
            text: $searchText,
            placement: .navigationBarDrawer(displayMode: .automatic),
            prompt: "Workspaces..."
        )
        .toolbar {
            ToolbarItemGroup(placement: .topBarTrailing) {
                Button {
                    showFilter = true
                } label: {
                    WPFThemeBadge {
                        Image(systemName: "line.3.horizontal.decrease")
                    } badge: {
                        if filter != .all {
                            Circle()
                                .fill(WPFTheme.accent)
                                .frame(width: 8, height: 8)
                        }
                    }
                }
                .accessibilityLabel("Filter Workspaces")
                .accessibilityIdentifier("workspacePanel.filter")

                Button {
                    workspaceEditor = WPFWorkspaceEditorContext(workspace: nil)
                } label: {
                    Image(systemName: "folder.badge.plus")
                }
                .accessibilityLabel("Add Workspace")
                .accessibilityIdentifier("workspacePanel.add")
            }
        }
        .sheet(item: $workspaceEditor) { context in
            WPFWorkspaceEditorSheet(workspace: context.workspace) { workspace in
                saveWorkspace(workspace)
            }
        }
        .sheet(isPresented: $showFilter) {
            WPFWorkspaceFilterSheet(filter: $filter)
        }
        .confirmationDialog(
            pendingRemoval?.title ?? "Remove",
            isPresented: removalDialogPresented,
            titleVisibility: .visible
        ) {
            Button("Remove", role: .destructive) {
                performPendingRemoval()
            }
            Button("Cancel", role: .cancel) {
                pendingRemoval = nil
            }
        } message: {
            Text(pendingRemoval?.message ?? "")
        }
        .onAppear {
            loadIfNeeded()
        }
        .onChange(of: workspaces) { _, updated in
            guard didLoad else { return }
            persist(updated)
        }
        .onChange(of: selection) { _, updated in
            guard didLoad else { return }
            if updated.isEmpty {
                storedSelection = ""
            } else if workspaces.contains(where: { $0.id.uuidString == updated }) {
                storedSelection = updated
            }
        }
        .accessibilityIdentifier("workspacePanel.root")
    }

    private var removalDialogPresented: Binding<Bool> {
        Binding(
            get: { pendingRemoval != nil },
            set: { isPresented in
                if !isPresented { pendingRemoval = nil }
            }
        )
    }

    private var filteredWorkspaces: [WPFWorkspace] {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines)

        return workspaces.filter { workspace in
            let matchesFilter: Bool
            switch filter {
            case .all:
                matchesFilter = true
            case .withRepositories:
                matchesFilter = workspace.repositoryCount > 0
            case .withoutRepositories:
                matchesFilter = workspace.repositoryCount == 0
            }

            guard matchesFilter else { return false }
            guard !query.isEmpty else { return true }

            if workspace.name.localizedCaseInsensitiveContains(query)
                || workspace.folderPath.localizedCaseInsensitiveContains(query) {
                return true
            }

            return workspace.projects.contains { project in
                project.name.localizedCaseInsensitiveContains(query)
                    || project.localPath.localizedCaseInsensitiveContains(query)
                    || project.repository?.name.localizedCaseInsensitiveContains(query) == true
                    || project.repository?.remoteURL.localizedCaseInsensitiveContains(query) == true
                    || project.repository?.defaultBranch.localizedCaseInsensitiveContains(query) == true
            }
        }
    }

    private var selectionRow: some View {
        Button {
            select(workspaceID: "")
        } label: {
            HStack(spacing: 12) {
                WPFIconTile(systemName: "square.stack.3d.up", isSelected: selection.isEmpty)

                VStack(alignment: .leading, spacing: 3) {
                    Text("All Workspaces")
                        .font(.body.weight(.semibold))
                        .foregroundStyle(WPFTheme.textPrimary)
                    Text("Show agents from every workspace")
                        .font(.footnote)
                        .foregroundStyle(WPFTheme.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                }

                Spacer(minLength: 8)

                if selection.isEmpty {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.title3)
                        .foregroundStyle(WPFTheme.iconAccent)
                        .accessibilityHidden(true)
                } else {
                    Image(systemName: "circle")
                        .font(.title3)
                        .foregroundStyle(WPFTheme.textTertiary)
                        .accessibilityHidden(true)
                }
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .wpfCardRow()
        .accessibilityLabel(selection.isEmpty ? "All Workspaces, selected" : "All Workspaces")
        .accessibilityIdentifier("workspacePanel.selection.all")
    }

    private var emptyWorkspaceRow: some View {
        VStack(spacing: 18) {
            Image(systemName: "folder.badge.plus")
                .font(.system(.largeTitle, design: .rounded))
                .foregroundStyle(WPFTheme.iconAccent)
                .accessibilityHidden(true)

            VStack(spacing: 6) {
                Text("No Workspaces Yet")
                    .font(.custom("CursorGothic-Bold", size: 19, relativeTo: .title3))
                    .foregroundStyle(WPFTheme.textPrimary)
                Text("Add a local workspace, then organize its projects and repository details on this device.")
                    .font(.subheadline)
                    .foregroundStyle(WPFTheme.textSecondary)
                    .multilineTextAlignment(.center)
                    .fixedSize(horizontal: false, vertical: true)
            }

            addWorkspaceButton
        }
        .padding(22)
        .frame(maxWidth: .infinity)
        .background(WPFTheme.elevated, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .stroke(WPFTheme.border, lineWidth: 0.5)
        }
        .wpfListRow()
        .accessibilityIdentifier("workspacePanel.empty")
    }

    private var noMatchesRow: some View {
        VStack(spacing: 14) {
            Image(systemName: "magnifyingglass")
                .font(.title2)
                .foregroundStyle(WPFTheme.iconSecondary)
                .accessibilityHidden(true)

            VStack(spacing: 4) {
                Text("No Matching Workspaces")
                    .font(.headline)
                    .foregroundStyle(WPFTheme.textPrimary)
                Text("Try another search or show all workspaces.")
                    .font(.subheadline)
                    .foregroundStyle(WPFTheme.textSecondary)
                    .multilineTextAlignment(.center)
            }

            if filter != .all || !searchText.isEmpty {
                Button("Show All") {
                    withAnimation(.snappy) {
                        searchText = ""
                        filter = .all
                    }
                }
                .buttonStyle(WPFSecondaryButtonStyle())
                .accessibilityIdentifier("workspacePanel.clearFilters")
            }
        }
        .padding(22)
        .frame(maxWidth: .infinity)
        .background(WPFTheme.elevated, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .stroke(WPFTheme.border, lineWidth: 0.5)
        }
        .wpfListRow()
    }

    private var footerRow: some View {
        VStack(spacing: 0) {
            sourceControlLink(title: "Connect Source Control")

            if !workspaces.isEmpty {
                Divider()
                    .overlay(WPFTheme.border)

                Button {
                    workspaceEditor = WPFWorkspaceEditorContext(workspace: nil)
                } label: {
                    Label("Add Workspace", systemImage: "folder.badge.plus")
                        .font(.body.weight(.medium))
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.vertical, 13)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .foregroundStyle(WPFTheme.textPrimary)
                .accessibilityIdentifier("workspacePanel.footer.add")
            }
        }
        .padding(.horizontal, 16)
        .background(WPFTheme.elevated, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .stroke(WPFTheme.border, lineWidth: 0.5)
        }
        .wpfListRow()
        .accessibilityIdentifier("workspacePanel.footer")
    }

    private var addWorkspaceButton: some View {
        Button {
            workspaceEditor = WPFWorkspaceEditorContext(workspace: nil)
        } label: {
            Label("Add Workspace", systemImage: "folder.badge.plus")
        }
        .buttonStyle(WPFPrimaryButtonStyle())
        .accessibilityIdentifier("workspacePanel.empty.add")
    }

    private func sourceControlLink(title: String) -> some View {
        NavigationLink {
            WPFSourceControlSetupView(workspaces: $workspaces)
        } label: {
            Label(title, systemImage: "arrow.triangle.branch")
                .font(.body.weight(.medium))
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.vertical, 12)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .foregroundStyle(WPFTheme.iconAccent)
        .accessibilityIdentifier("workspacePanel.sourceControl")
    }

    private func workspaceRow(_ workspace: WPFWorkspace) -> some View {
        let isSelected = selection == workspace.id.uuidString

        return HStack(spacing: 10) {
            Button {
                select(workspaceID: workspace.id.uuidString)
            } label: {
                HStack(spacing: 12) {
                    WPFIconTile(systemName: "folder.fill", isSelected: isSelected)

                    VStack(alignment: .leading, spacing: 4) {
                        ViewThatFits(in: .horizontal) {
                            HStack(alignment: .firstTextBaseline, spacing: 8) {
                                workspaceName(workspace)
                                if isSelected {
                                    WPFStatusPill(title: "Selected", systemName: "checkmark")
                                }
                            }

                            VStack(alignment: .leading, spacing: 5) {
                                workspaceName(workspace)
                                if isSelected {
                                    WPFStatusPill(title: "Selected", systemName: "checkmark")
                                }
                            }
                        }

                        Text(workspace.folderPath)
                            .font(.footnote)
                            .foregroundStyle(WPFTheme.textSecondary)
                            .lineLimit(2)
                            .truncationMode(.middle)

                        Text(workspaceSummary(workspace))
                            .font(.caption)
                            .foregroundStyle(WPFTheme.textTertiary)
                            .lineLimit(2)
                    }

                    Spacer(minLength: 4)
                }
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel(
                isSelected
                    ? "\(workspace.name), selected, \(workspaceSummary(workspace))"
                    : "\(workspace.name), \(workspaceSummary(workspace))"
            )
            .accessibilityIdentifier("workspacePanel.row.\(workspace.id.uuidString)")

            NavigationLink {
                WPFWorkspaceDetailView(
                    workspaceID: workspace.id,
                    workspaces: $workspaces,
                    selection: $selection,
                    onDelete: {
                        removeWorkspace(id: workspace.id)
                    }
                )
            } label: {
                Image(systemName: "chevron.right")
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(WPFTheme.textTertiary)
                    .frame(width: 40, height: 44)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("\(workspace.name) Details")
            .accessibilityIdentifier("workspacePanel.details.\(workspace.id.uuidString)")
        }
        .wpfCardRow()
        .swipeActions(edge: .trailing, allowsFullSwipe: false) {
            Button(role: .destructive) {
                pendingRemoval = WPFRemovalRequest(target: .workspace(workspace))
            } label: {
                Label("Remove", systemImage: "trash")
            }
        }
        .contextMenu {
            Button {
                workspaceEditor = WPFWorkspaceEditorContext(workspace: workspace)
            } label: {
                Label("Edit Workspace", systemImage: "pencil")
            }

            Button(role: .destructive) {
                pendingRemoval = WPFRemovalRequest(target: .workspace(workspace))
            } label: {
                Label("Remove Workspace", systemImage: "trash")
            }
        }
    }

    private func workspaceName(_ workspace: WPFWorkspace) -> some View {
        Text(workspace.name)
            .font(.body.weight(.semibold))
            .foregroundStyle(WPFTheme.textPrimary)
            .lineLimit(2)
    }

    private func workspaceSummary(_ workspace: WPFWorkspace) -> String {
        let projectLabel = workspace.projects.count == 1 ? "1 project" : "\(workspace.projects.count) projects"
        let repositoryLabel = workspace.repositoryCount == 1 ? "1 repository" : "\(workspace.repositoryCount) repositories"
        return "\(projectLabel) · \(repositoryLabel)"
    }

    private func loadIfNeeded() {
        guard !didLoad else { return }
        didLoad = true

        if let data = storedWorkspaces.data(using: .utf8),
           let decoded = try? JSONDecoder().decode([WPFWorkspace].self, from: data) {
            workspaces = decoded
        } else {
            workspaces = []
        }

        reconcileSelection()
    }

    private func reconcileSelection() {
        if !selection.isEmpty,
           workspaces.contains(where: { $0.id.uuidString == selection }) {
            storedSelection = selection
        } else if !storedSelection.isEmpty,
                  workspaces.contains(where: { $0.id.uuidString == storedSelection }) {
            selection = storedSelection
        } else {
            selection = ""
            storedSelection = ""
        }
    }

    private func persist(_ updated: [WPFWorkspace]) {
        guard let data = try? JSONEncoder().encode(updated),
              let encoded = String(data: data, encoding: .utf8) else {
            return
        }
        storedWorkspaces = encoded
    }

    private func select(workspaceID: String) {
        guard workspaceID.isEmpty || workspaces.contains(where: { $0.id.uuidString == workspaceID }) else {
            return
        }
        withAnimation(.snappy) {
            selection = workspaceID
        }
        storedSelection = workspaceID
    }

    private func saveWorkspace(_ workspace: WPFWorkspace) {
        if let index = workspaces.firstIndex(where: { $0.id == workspace.id }) {
            workspaces[index] = workspace
        } else {
            workspaces.append(workspace)
            select(workspaceID: workspace.id.uuidString)
        }
    }

    private func removeWorkspace(id: UUID) {
        workspaces.removeAll { $0.id == id }
        if selection == id.uuidString {
            selection = ""
            storedSelection = ""
        }
    }

    private func performPendingRemoval() {
        guard let request = pendingRemoval else { return }
        pendingRemoval = nil

        switch request.target {
        case .workspace(let workspace):
            withAnimation(.snappy) {
                removeWorkspace(id: workspace.id)
            }
        case .project(let workspaceID, let project):
            guard let index = workspaces.firstIndex(where: { $0.id == workspaceID }) else { return }
            workspaces[index].projects.removeAll { $0.id == project.id }
        }
    }
}

@MainActor
private struct WPFWorkspaceDetailView: View {
    let workspaceID: UUID
    @Binding var workspaces: [WPFWorkspace]
    @Binding var selection: String
    let onDelete: () -> Void

    @Environment(\.dismiss) private var dismiss
    @State private var workspaceEditor: WPFWorkspaceEditorContext?
    @State private var projectEditor: WPFProjectEditorContext?
    @State private var pendingRemoval: WPFRemovalRequest?

    private var workspace: WPFWorkspace? {
        workspaces.first(where: { $0.id == workspaceID })
    }

    var body: some View {
        Group {
            if let workspace {
                List {
                    workspaceHeader(workspace)

                    Section {
                        if workspace.projects.isEmpty {
                            noProjectsRow
                        } else {
                            ForEach(workspace.projects) { project in
                                projectRow(project, in: workspace)
                            }
                            .onDelete { offsets in
                                deleteProjects(at: offsets, in: workspace.id)
                            }
                        }
                    } header: {
                        projectsHeader(workspace)
                    }

                    Section {
                        sourceControlSummary(workspace)
                    } header: {
                        Text("Source Control")
                            .font(.custom("CursorGothic-Bold", size: 16, relativeTo: .headline))
                            .foregroundStyle(WPFTheme.textPrimary)
                            .textCase(nil)
                    } footer: {
                        Text("Repository details stay on this device. No account is signed in and no remote is contacted.")
                            .foregroundStyle(WPFTheme.textSecondary)
                    }

                    Section {
                        Button(role: .destructive) {
                            pendingRemoval = WPFRemovalRequest(target: .workspace(workspace))
                        } label: {
                            Label("Remove Workspace", systemImage: "trash")
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                        .accessibilityIdentifier("workspacePanel.detail.remove")
                    }
                }
                .listStyle(.insetGrouped)
                .scrollContentBackground(.hidden)
                .background(WPFTheme.chrome)
            } else {
                ContentUnavailableView(
                    "Workspace Unavailable",
                    systemImage: "folder",
                    description: Text("This workspace was removed.")
                )
                .background(WPFTheme.chrome)
            }
        }
        .navigationTitle(workspace?.name ?? "Workspace")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Edit") {
                    guard let workspace else { return }
                    workspaceEditor = WPFWorkspaceEditorContext(workspace: workspace)
                }
                .disabled(workspace == nil)
                .accessibilityIdentifier("workspacePanel.detail.edit")
            }
        }
        .sheet(item: $workspaceEditor) { context in
            WPFWorkspaceEditorSheet(workspace: context.workspace) { updated in
                guard let index = workspaces.firstIndex(where: { $0.id == updated.id }) else { return }
                workspaces[index] = updated
            }
        }
        .sheet(item: $projectEditor) { context in
            WPFProjectEditorSheet(
                workspaces: workspaces,
                initialWorkspaceID: context.workspaceID,
                project: context.project,
                allowsWorkspaceSelection: context.allowsWorkspaceSelection
            ) { targetWorkspaceID, project in
                saveProject(project, in: targetWorkspaceID)
            }
        }
        .confirmationDialog(
            pendingRemoval?.title ?? "Remove",
            isPresented: removalDialogPresented,
            titleVisibility: .visible
        ) {
            Button("Remove", role: .destructive) {
                pendingRemoval = nil
                onDelete()
                dismiss()
            }
            Button("Cancel", role: .cancel) {
                pendingRemoval = nil
            }
        } message: {
            Text(pendingRemoval?.message ?? "")
        }
    }

    private var removalDialogPresented: Binding<Bool> {
        Binding(
            get: { pendingRemoval != nil },
            set: { isPresented in
                if !isPresented { pendingRemoval = nil }
            }
        )
    }

    private func workspaceHeader(_ workspace: WPFWorkspace) -> some View {
        let isSelected = selection == workspace.id.uuidString

        return Section {
            VStack(alignment: .leading, spacing: 16) {
                HStack(alignment: .top, spacing: 14) {
                    WPFIconTile(
                        systemName: "folder.fill",
                        isSelected: isSelected,
                        size: 50,
                        symbolSize: 22
                    )

                    VStack(alignment: .leading, spacing: 5) {
                        Text(workspace.name)
                            .font(.custom("CursorGothic-Bold", size: 22, relativeTo: .title2))
                            .foregroundStyle(WPFTheme.textPrimary)
                            .fixedSize(horizontal: false, vertical: true)
                        Text(workspace.folderPath)
                            .font(.subheadline)
                            .foregroundStyle(WPFTheme.textSecondary)
                            .textSelection(.enabled)
                            .fixedSize(horizontal: false, vertical: true)
                    }

                    Spacer(minLength: 4)
                }

                ViewThatFits(in: .horizontal) {
                    HStack(spacing: 8) {
                        WPFStatusPill(title: "Local only", systemName: "iphone")
                        if isSelected {
                            WPFStatusPill(title: "Selected", systemName: "checkmark")
                        }
                    }
                    VStack(alignment: .leading, spacing: 8) {
                        WPFStatusPill(title: "Local only", systemName: "iphone")
                        if isSelected {
                            WPFStatusPill(title: "Selected", systemName: "checkmark")
                        }
                    }
                }

                ViewThatFits(in: .horizontal) {
                    HStack(spacing: 10) {
                        selectWorkspaceButton(workspace, isSelected: isSelected)
                        editWorkspaceButton(workspace)
                    }
                    VStack(spacing: 10) {
                        selectWorkspaceButton(workspace, isSelected: isSelected)
                        editWorkspaceButton(workspace)
                    }
                }
            }
            .padding(.vertical, 6)
        }
        .listRowBackground(WPFTheme.elevated)
    }

    private func selectWorkspaceButton(_ workspace: WPFWorkspace, isSelected: Bool) -> some View {
        Button {
            withAnimation(.snappy) {
                selection = isSelected ? "" : workspace.id.uuidString
            }
        } label: {
            Label(
                isSelected ? "Clear Selection" : "Select Workspace",
                systemImage: isSelected ? "xmark.circle" : "checkmark.circle"
            )
            .frame(maxWidth: .infinity)
        }
        .buttonStyle(WPFSelectWorkspaceButtonStyle(isSelected: isSelected))
        .accessibilityIdentifier("workspacePanel.detail.select")
    }

    private func editWorkspaceButton(_ workspace: WPFWorkspace) -> some View {
        Button {
            workspaceEditor = WPFWorkspaceEditorContext(workspace: workspace)
        } label: {
            Label("Edit Workspace", systemImage: "pencil")
                .frame(maxWidth: .infinity)
        }
        .buttonStyle(WPFSecondaryButtonStyle())
        .accessibilityIdentifier("workspacePanel.detail.editWorkspace")
    }

    private func projectsHeader(_ workspace: WPFWorkspace) -> some View {
        ViewThatFits(in: .horizontal) {
            HStack {
                projectsTitle
                Spacer()
                addProjectButton(workspace)
            }
            VStack(alignment: .leading, spacing: 8) {
                projectsTitle
                addProjectButton(workspace)
            }
        }
    }

    private var projectsTitle: some View {
        Text("Projects")
            .font(.custom("CursorGothic-Bold", size: 16, relativeTo: .headline))
            .foregroundStyle(WPFTheme.textPrimary)
            .textCase(nil)
    }

    private func addProjectButton(_ workspace: WPFWorkspace) -> some View {
        Button {
            projectEditor = WPFProjectEditorContext(
                workspaceID: workspace.id,
                project: nil,
                allowsWorkspaceSelection: false
            )
        } label: {
            Label("Add Project", systemImage: "plus")
                .font(.subheadline.weight(.medium))
        }
        .accessibilityIdentifier("workspacePanel.detail.addProject")
    }

    private var noProjectsRow: some View {
        VStack(alignment: .leading, spacing: 8) {
            Label("No Projects", systemImage: "square.stack.3d.up")
                .font(.headline)
                .foregroundStyle(WPFTheme.textPrimary)
            Text("Add a project to describe its local path and repository details.")
                .font(.subheadline)
                .foregroundStyle(WPFTheme.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(.vertical, 8)
        .listRowBackground(WPFTheme.elevated)
        .accessibilityIdentifier("workspacePanel.detail.noProjects")
    }

    private func projectRow(_ project: WPFProject, in workspace: WPFWorkspace) -> some View {
        Button {
            projectEditor = WPFProjectEditorContext(
                workspaceID: workspace.id,
                project: project,
                allowsWorkspaceSelection: false
            )
        } label: {
            HStack(alignment: .top, spacing: 12) {
                Image(systemName: project.repository?.provider.symbolName ?? "shippingbox")
                    .font(.body.weight(.medium))
                    .foregroundStyle(WPFTheme.iconAccent)
                    .frame(width: 28)
                    .accessibilityHidden(true)

                VStack(alignment: .leading, spacing: 4) {
                    Text(project.name)
                        .font(.body.weight(.semibold))
                        .foregroundStyle(WPFTheme.textPrimary)
                        .lineLimit(2)

                    if !project.localPath.isEmpty {
                        Text(project.localPath)
                            .font(.footnote)
                            .foregroundStyle(WPFTheme.textSecondary)
                            .lineLimit(2)
                            .truncationMode(.middle)
                    }

                    if let repository = project.repository {
                        Text(repositorySummary(repository))
                            .font(.caption)
                            .foregroundStyle(WPFTheme.textTertiary)
                            .lineLimit(2)
                    } else {
                        Text("No repository details")
                            .font(.caption)
                            .foregroundStyle(WPFTheme.textTertiary)
                    }
                }

                Spacer(minLength: 4)

                Image(systemName: "chevron.right")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(WPFTheme.textTertiary)
                    .padding(.top, 2)
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .listRowBackground(WPFTheme.elevated)
        .contextMenu {
            Button {
                projectEditor = WPFProjectEditorContext(
                    workspaceID: workspace.id,
                    project: project,
                    allowsWorkspaceSelection: false
                )
            } label: {
                Label("Edit Project", systemImage: "pencil")
            }

            Button(role: .destructive) {
                pendingRemoval = WPFRemovalRequest(
                    target: .project(workspaceID: workspace.id, project)
                )
            } label: {
                Label("Remove Project", systemImage: "trash")
            }
        }
        .accessibilityLabel("\(project.name), \(projectAccessibilitySummary(project))")
        .accessibilityHint("Opens project and repository details")
        .accessibilityIdentifier("workspacePanel.project.\(project.id.uuidString)")
    }

    private func sourceControlSummary(_ workspace: WPFWorkspace) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .top, spacing: 12) {
                Image(systemName: "arrow.triangle.branch")
                    .font(.title3)
                    .foregroundStyle(WPFTheme.iconAccent)
                    .frame(width: 28)
                    .accessibilityHidden(true)

                VStack(alignment: .leading, spacing: 4) {
                    Text(workspace.repositoryCount == 0 ? "No Repositories Configured" : repositoryCountText(workspace))
                        .font(.body.weight(.semibold))
                        .foregroundStyle(WPFTheme.textPrimary)
                    Text("Not Connected")
                        .font(.caption.weight(.medium))
                        .foregroundStyle(WPFTheme.textSecondary)
                }

                Spacer(minLength: 4)
            }

            NavigationLink {
                WPFSourceControlSetupView(
                    workspaces: $workspaces,
                    initialWorkspaceID: workspace.id
                )
            } label: {
                Label("Connect Source Control", systemImage: "gearshape")
                    .font(.body.weight(.medium))
            }
            .accessibilityIdentifier("workspacePanel.detail.sourceControl")
        }
        .padding(.vertical, 4)
        .listRowBackground(WPFTheme.elevated)
    }

    private func repositoryCountText(_ workspace: WPFWorkspace) -> String {
        workspace.repositoryCount == 1
            ? "1 Repository Detail Saved"
            : "\(workspace.repositoryCount) Repository Details Saved"
    }

    private func repositorySummary(_ repository: WPFRepositoryDetails) -> String {
        var parts = [repository.provider.rawValue, repository.defaultBranch]
        if !repository.name.isEmpty {
            parts.insert(repository.name, at: 0)
        }
        return parts.joined(separator: " · ")
    }

    private func projectAccessibilitySummary(_ project: WPFProject) -> String {
        guard let repository = project.repository else { return "No repository details" }
        return "\(repository.provider.rawValue), \(repository.name), branch \(repository.defaultBranch), not connected"
    }

    private func saveProject(_ project: WPFProject, in workspaceID: UUID) {
        guard let index = workspaces.firstIndex(where: { $0.id == workspaceID }) else { return }
        if let projectIndex = workspaces[index].projects.firstIndex(where: { $0.id == project.id }) {
            workspaces[index].projects[projectIndex] = project
        } else {
            workspaces[index].projects.append(project)
        }
    }

    private func deleteProjects(at offsets: IndexSet, in workspaceID: UUID) {
        guard let index = workspaces.firstIndex(where: { $0.id == workspaceID }) else { return }
        workspaces[index].projects.remove(atOffsets: offsets)
    }
}

@MainActor
private struct WPFSourceControlSetupView: View {
    @Binding var workspaces: [WPFWorkspace]
    let initialWorkspaceID: UUID?

    @State private var projectEditor: WPFProjectEditorContext?
    @State private var savedLocallyNotice = false

    init(workspaces: Binding<[WPFWorkspace]>, initialWorkspaceID: UUID? = nil) {
        self._workspaces = workspaces
        self.initialWorkspaceID = initialWorkspaceID
    }

    private var repositoryRows: [WPFRepositoryRow] {
        workspaces.flatMap { workspace in
            workspace.projects.compactMap { project in
                guard project.repository != nil else { return nil }
                return WPFRepositoryRow(workspace: workspace, project: project)
            }
        }
    }

    var body: some View {
        List {
            Section {
                setupHeader
                    .listRowBackground(WPFTheme.elevated)
            }

            if !workspaces.isEmpty {
                Section {
                    if savedLocallyNotice {
                        savedNotice
                            .listRowBackground(WPFTheme.elevated)
                    }

                    Button {
                        guard let workspaceID = initialWorkspaceID ?? workspaces.first?.id else { return }
                        projectEditor = WPFProjectEditorContext(
                            workspaceID: workspaceID,
                            project: nil,
                            allowsWorkspaceSelection: true
                        )
                    } label: {
                        Label(
                            repositoryRows.isEmpty ? "Add Repository Details" : "Add Another Repository",
                            systemImage: "plus.circle.fill"
                        )
                        .font(.body.weight(.semibold))
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.vertical, 4)
                    }
                    .accessibilityIdentifier("workspacePanel.sourceControl.add")
                    .listRowBackground(WPFTheme.elevated)
                } header: {
                    Text("Local Repository Setup")
                        .font(.custom("CursorGothic-Bold", size: 16, relativeTo: .headline))
                        .foregroundStyle(WPFTheme.textPrimary)
                        .textCase(nil)
                } footer: {
                    Text("Saving records repository details locally. It does not sign in, connect, verify access, or contact a remote.")
                        .foregroundStyle(WPFTheme.textSecondary)
                }
            }

            if !repositoryRows.isEmpty {
                Section {
                    ForEach(repositoryRows) { row in
                        repositoryRow(row)
                    }
                } header: {
                    Text("Repositories")
                        .font(.custom("CursorGothic-Bold", size: 16, relativeTo: .headline))
                        .foregroundStyle(WPFTheme.textPrimary)
                        .textCase(nil)
                }
            }

            Section {
                Label("Manage GitHub access on github.com", systemImage: "globe")
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(WPFTheme.textPrimary)
                Text("GitHub account and organization access are not changed in this preview.")
                    .font(.footnote)
                    .foregroundStyle(WPFTheme.textSecondary)
            } header: {
                Text("GitHub Access")
                    .font(.custom("CursorGothic-Bold", size: 16, relativeTo: .headline))
                    .foregroundStyle(WPFTheme.textPrimary)
                    .textCase(nil)
            }
            .listRowBackground(WPFTheme.elevated)
            .accessibilityIdentifier("workspacePanel.sourceControl.githubNote")
        }
        .listStyle(.insetGrouped)
        .scrollContentBackground(.hidden)
        .background(WPFTheme.chrome)
        .navigationTitle("Connect Source Control")
        .navigationBarTitleDisplayMode(.inline)
        .sheet(item: $projectEditor) { context in
            WPFProjectEditorSheet(
                workspaces: workspaces,
                initialWorkspaceID: context.workspaceID,
                project: context.project,
                allowsWorkspaceSelection: context.allowsWorkspaceSelection
            ) { workspaceID, project in
                save(project, in: workspaceID)
            }
        }
        .accessibilityIdentifier("workspacePanel.sourceControl.screen")
    }

    private var setupHeader: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(alignment: .top, spacing: 14) {
                WPFIconTile(
                    systemName: "arrow.triangle.branch",
                    isSelected: false,
                    size: 52,
                    symbolSize: 23
                )

                VStack(alignment: .leading, spacing: 4) {
                    Text(setupTitle)
                        .font(.custom("CursorGothic-Bold", size: 19, relativeTo: .title3))
                        .foregroundStyle(WPFTheme.textPrimary)
                        .fixedSize(horizontal: false, vertical: true)
                    Text("Repository setup stays local. Add details for a project without signing in or opening a connection.")
                        .font(.subheadline)
                        .foregroundStyle(WPFTheme.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }

            ViewThatFits(in: .horizontal) {
                HStack(spacing: 8) {
                    WPFStatusPill(title: "Not Connected", systemName: "bolt.slash")
                    WPFStatusPill(title: "On This Device", systemName: "iphone")
                }
                VStack(alignment: .leading, spacing: 8) {
                    WPFStatusPill(title: "Not Connected", systemName: "bolt.slash")
                    WPFStatusPill(title: "On This Device", systemName: "iphone")
                }
            }

            if workspaces.isEmpty {
                Text("Add a workspace before saving repository details.")
                    .font(.footnote.weight(.medium))
                    .foregroundStyle(WPFTheme.textSecondary)
                    .padding(.top, 2)
            }
        }
        .padding(.vertical, 6)
    }

    private var setupTitle: String {
        if repositoryRows.isEmpty { return "No Repositories Configured" }
        if repositoryRows.count == 1 { return "1 Repository Configured" }
        return "\(repositoryRows.count) Repositories Configured"
    }

    private var savedNotice: some View {
        Label("Saved on this device. Still not connected.", systemImage: "checkmark.circle")
            .font(.subheadline.weight(.medium))
            .foregroundStyle(WPFTheme.textPrimary)
            .accessibilityIdentifier("workspacePanel.sourceControl.savedLocally")
    }

    private func repositoryRow(_ row: WPFRepositoryRow) -> some View {
        Button {
            projectEditor = WPFProjectEditorContext(
                workspaceID: row.workspace.id,
                project: row.project,
                allowsWorkspaceSelection: false
            )
        } label: {
            HStack(alignment: .top, spacing: 12) {
                Image(systemName: row.project.repository?.provider.symbolName ?? "arrow.triangle.branch")
                    .font(.body.weight(.medium))
                    .foregroundStyle(WPFTheme.iconAccent)
                    .frame(width: 28)
                    .accessibilityHidden(true)

                VStack(alignment: .leading, spacing: 4) {
                    Text(row.project.repository?.name ?? row.project.name)
                        .font(.body.weight(.semibold))
                        .foregroundStyle(WPFTheme.textPrimary)
                        .lineLimit(2)

                    if let repository = row.project.repository {
                        Text("\(row.workspace.name) · \(repository.provider.rawValue) · \(repository.defaultBranch)")
                            .font(.footnote)
                            .foregroundStyle(WPFTheme.textSecondary)
                            .fixedSize(horizontal: false, vertical: true)

                        if !repository.remoteURL.isEmpty {
                            Text(repository.remoteURL)
                                .font(.caption)
                                .foregroundStyle(WPFTheme.textTertiary)
                                .lineLimit(2)
                                .truncationMode(.middle)
                        }
                    }

                    Text("Not Connected")
                        .font(.caption.weight(.medium))
                        .foregroundStyle(WPFTheme.textSecondary)
                }

                Spacer(minLength: 4)

                Image(systemName: "chevron.right")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(WPFTheme.textTertiary)
                    .padding(.top, 2)
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .listRowBackground(WPFTheme.elevated)
        .accessibilityLabel("\(row.project.repository?.name ?? row.project.name), \(row.workspace.name), not connected")
        .accessibilityHint("Opens repository details")
    }

    private func save(_ project: WPFProject, in workspaceID: UUID) {
        guard let index = workspaces.firstIndex(where: { $0.id == workspaceID }) else { return }
        if let projectIndex = workspaces[index].projects.firstIndex(where: { $0.id == project.id }) {
            workspaces[index].projects[projectIndex] = project
        } else {
            workspaces[index].projects.append(project)
        }
        withAnimation(.snappy) {
            savedLocallyNotice = true
        }
    }
}

private struct WPFRepositoryRow: Identifiable {
    let workspace: WPFWorkspace
    let project: WPFProject

    var id: UUID { project.id }
}

@MainActor
private struct WPFWorkspaceEditorSheet: View {
    @Environment(\.dismiss) private var dismiss

    let existing: WPFWorkspace?
    let onSave: (WPFWorkspace) -> Void

    @State private var name: String
    @State private var folderPath: String

    init(workspace: WPFWorkspace?, onSave: @escaping (WPFWorkspace) -> Void) {
        self.existing = workspace
        self.onSave = onSave
        self._name = State(initialValue: workspace?.name ?? "")
        self._folderPath = State(initialValue: workspace?.folderPath ?? "")
    }

    private var trimmedName: String {
        name.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private var trimmedPath: String {
        folderPath.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private var canSave: Bool {
        !trimmedName.isEmpty && !trimmedPath.isEmpty
    }

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Workspace Name", text: $name)
                        .textInputAutocapitalization(.words)
                        .accessibilityIdentifier("workspacePanel.editor.name")

                    TextField("Folder Path", text: $folderPath)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .accessibilityIdentifier("workspacePanel.editor.path")
                } header: {
                    Text("Workspace")
                } footer: {
                    Text("Use a name you recognize and a folder path from your computer. This preview does not inspect files or folders.")
                }

                Section {
                    Label("Workspace details are stored only on this device.", systemImage: "iphone")
                        .foregroundStyle(WPFTheme.textSecondary)
                    Label("No account or remote service is connected.", systemImage: "bolt.slash")
                        .foregroundStyle(WPFTheme.textSecondary)
                }
                .accessibilityIdentifier("workspacePanel.editor.localNote")
            }
            .navigationTitle(existing == nil ? "Add Workspace" : "Edit Workspace")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                    .accessibilityIdentifier("workspacePanel.editor.cancel")
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button(existing == nil ? "Add" : "Save") {
                        save()
                    }
                    .disabled(!canSave)
                    .accessibilityIdentifier("workspacePanel.editor.save")
                }
            }
        }
        .presentationDetents([.large])
        .tint(WPFTheme.iconAccent)
    }

    private func save() {
        guard canSave else { return }
        let workspace = WPFWorkspace(
            id: existing?.id ?? UUID(),
            name: trimmedName,
            folderPath: trimmedPath,
            projects: existing?.projects ?? []
        )
        onSave(workspace)
        dismiss()
    }
}

@MainActor
private struct WPFProjectEditorSheet: View {
    @Environment(\.dismiss) private var dismiss

    let workspaces: [WPFWorkspace]
    let existing: WPFProject?
    let allowsWorkspaceSelection: Bool
    let onSave: (UUID, WPFProject) -> Void
    private let fromInbox: Bool

    @State private var workspaceID: UUID
    @State private var name: String
    @State private var localPath: String
    @State private var includesRepository: Bool
    @State private var provider: WPFRepositoryProvider
    @State private var repositoryName: String
    @State private var remoteURL: String
    @State private var defaultBranch: String

    init(
        workspaces: [WPFWorkspace],
        initialWorkspaceID: UUID,
        project: WPFProject?,
        allowsWorkspaceSelection: Bool,
        fromInbox: Bool = false,
        onSave: @escaping (UUID, WPFProject) -> Void
    ) {
        self.workspaces = workspaces
        self.existing = project
        self.allowsWorkspaceSelection = allowsWorkspaceSelection
        self.onSave = onSave
        self.fromInbox = fromInbox
        self._workspaceID = State(initialValue: initialWorkspaceID)
        self._name = State(initialValue: project?.name ?? "")
        self._localPath = State(initialValue: project?.localPath ?? "")
        self._includesRepository = State(initialValue: project?.repository != nil)
        self._provider = State(initialValue: project?.repository?.provider ?? .git)
        self._repositoryName = State(initialValue: project?.repository?.name ?? "")
        self._remoteURL = State(initialValue: project?.repository?.remoteURL ?? "")
        self._defaultBranch = State(initialValue: project?.repository?.defaultBranch ?? "main")
    }

    private var trimmedName: String {
        name.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private var trimmedRepositoryName: String {
        repositoryName.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private var trimmedBranch: String {
        defaultBranch.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private var canSave: Bool {
        guard workspaces.contains(where: { $0.id == workspaceID }),
              !trimmedName.isEmpty else {
            return false
        }
        if includesRepository {
            return !trimmedRepositoryName.isEmpty && !trimmedBranch.isEmpty
        }
        return true
    }

    private var navigationTitle: String {
        if existing != nil { return "Edit Project" }
        if fromInbox { return "New Project" }
        return allowsWorkspaceSelection ? "Add Repository" : "Add Project"
    }

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    if allowsWorkspaceSelection {
                        Picker("Workspace", selection: $workspaceID) {
                            ForEach(workspaces) { workspace in
                                Text(workspace.name).tag(workspace.id)
                            }
                        }
                    } else if let workspace = workspaces.first(where: { $0.id == workspaceID }) {
                        HStack {
                            Text("Workspace")
                            Spacer()
                            Text(workspace.name)
                                .foregroundStyle(WPFTheme.textSecondary)
                                .multilineTextAlignment(.trailing)
                        }
                    }
                }

                Section {
                    TextField("Project Name", text: $name)
                        .textInputAutocapitalization(.words)
                        .accessibilityIdentifier("workspacePanel.projectEditor.name")

                    TextField("Local Path (Optional)", text: $localPath)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .accessibilityIdentifier("workspacePanel.projectEditor.path")
                } header: {
                    Text("Project")
                } footer: {
                    Text("Leave the local path empty to use the workspace folder.")
                }

                Section {
                    Toggle("Repository Details", isOn: $includesRepository.animation())
                        .accessibilityIdentifier("workspacePanel.projectEditor.includesRepository")

                    if includesRepository {
                        Picker("Provider", selection: $provider) {
                            ForEach(WPFRepositoryProvider.allCases) { option in
                                Label(option.rawValue, systemImage: option.symbolName)
                                    .tag(option)
                            }
                        }

                        TextField("Repository Name", text: $repositoryName)
                            .textInputAutocapitalization(.never)
                            .autocorrectionDisabled()
                            .accessibilityIdentifier("workspacePanel.projectEditor.repositoryName")

                        TextField("Remote URL (Optional)", text: $remoteURL)
                            .keyboardType(.URL)
                            .textInputAutocapitalization(.never)
                            .autocorrectionDisabled()
                            .accessibilityIdentifier("workspacePanel.projectEditor.remoteURL")

                        TextField("Default Branch", text: $defaultBranch)
                            .textInputAutocapitalization(.never)
                            .autocorrectionDisabled()
                            .accessibilityIdentifier("workspacePanel.projectEditor.branch")

                        HStack {
                            Text("Status")
                            Spacer()
                            Text("Not Connected")
                                .foregroundStyle(WPFTheme.textSecondary)
                        }
                        .accessibilityElement(children: .combine)
                        .accessibilityIdentifier("workspacePanel.projectEditor.status")
                    }
                } header: {
                    Text("Source Control")
                } footer: {
                    if includesRepository {
                        Text("These details are saved only on this device. They are not verified, and no account is signed in or remote contacted.")
                    } else {
                        Text("Turn on repository details to record a provider, repository name, remote URL, and default branch.")
                    }
                }

                if includesRepository, provider == .github {
                    Section {
                        Label("GitHub access is managed outside this preview.", systemImage: "info.circle")
                            .foregroundStyle(WPFTheme.textSecondary)
                            .accessibilityIdentifier("workspacePanel.projectEditor.githubNote")
                    }
                }

                if existing != nil, !allowsWorkspaceSelection {
                    Section {
                        Label("The project stays in its current workspace.", systemImage: "folder")
                            .foregroundStyle(WPFTheme.textSecondary)
                    }
                }
            }
            .navigationTitle(navigationTitle)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                    .accessibilityIdentifier("workspacePanel.projectEditor.cancel")
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button(existing == nil ? "Add" : "Save") {
                        save()
                    }
                    .disabled(!canSave)
                    .accessibilityIdentifier("workspacePanel.projectEditor.save")
                }
            }
        }
        .presentationDetents([.large])
        .tint(WPFTheme.iconAccent)
    }

    private func save() {
        guard canSave else { return }

        let repository: WPFRepositoryDetails?
        if includesRepository {
            repository = WPFRepositoryDetails(
                provider: provider,
                name: trimmedRepositoryName,
                remoteURL: remoteURL.trimmingCharacters(in: .whitespacesAndNewlines),
                defaultBranch: trimmedBranch
            )
        } else {
            repository = nil
        }

        let project = WPFProject(
            id: existing?.id ?? UUID(),
            name: trimmedName,
            localPath: localPath.trimmingCharacters(in: .whitespacesAndNewlines),
            repository: repository
        )
        onSave(workspaceID, project)
        dismiss()
    }
}

@MainActor
private struct WPFWorkspaceFilterSheet: View {
    @Environment(\.dismiss) private var dismiss
    @Binding var filter: WPFWorkspaceFilter

    var body: some View {
        NavigationStack {
            List {
                Section {
                    ForEach(WPFWorkspaceFilter.allCases) { option in
                        Button {
                            filter = option
                        } label: {
                            HStack(spacing: 12) {
                                Image(systemName: option.symbolName)
                                    .foregroundStyle(WPFTheme.iconAccent)
                                    .frame(width: 24)
                                Text(option.title)
                                    .foregroundStyle(WPFTheme.textPrimary)
                                Spacer()
                                if filter == option {
                                    Image(systemName: "checkmark")
                                        .font(.body.weight(.semibold))
                                        .foregroundStyle(WPFTheme.iconAccent)
                                }
                            }
                            .contentShape(Rectangle())
                        }
                        .buttonStyle(.plain)
                        .accessibilityLabel("\(option.title)\(filter == option ? ", selected" : "")")
                    }
                } header: {
                    Text("Repos")
                        .font(.custom("CursorGothic-Bold", size: 16, relativeTo: .headline))
                        .foregroundStyle(WPFTheme.textPrimary)
                        .textCase(nil)
                }
            }
            .listStyle(.insetGrouped)
            .scrollContentBackground(.hidden)
            .background(WPFTheme.chrome)
            .navigationTitle("Show")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") {
                        dismiss()
                    }
                    .accessibilityIdentifier("workspacePanel.filter.done")
                }
            }
        }
        .presentationDetents([.medium])
        .tint(WPFTheme.iconAccent)
    }
}

private struct WPFIconTile: View {
    let systemName: String
    let isSelected: Bool
    var size: CGFloat = 42
    var symbolSize: CGFloat = 18

    var body: some View {
        Image(systemName: systemName)
            .font(.system(size: symbolSize, weight: .semibold))
            .foregroundStyle(isSelected ? WPFTheme.iconAccent : WPFTheme.iconSecondary)
            .frame(width: size, height: size)
            .background(
                isSelected ? WPFTheme.iconAccent.opacity(0.14) : WPFTheme.tertiary,
                in: RoundedRectangle(cornerRadius: size * 0.3, style: .continuous)
            )
            .accessibilityHidden(true)
    }
}

private struct WPFStatusPill: View {
    let title: String
    let systemName: String

    var body: some View {
        Label(title, systemImage: systemName)
            .font(.caption.weight(.medium))
            .foregroundStyle(WPFTheme.textSecondary)
            .padding(.horizontal, 9)
            .padding(.vertical, 5)
            .background(WPFTheme.tertiary, in: Capsule())
            .fixedSize(horizontal: true, vertical: false)
    }
}

private struct WPFThemeBadge<Content: View, Badge: View>: View {
    let content: Content
    let badge: Badge

    init(
        @ViewBuilder content: () -> Content,
        @ViewBuilder badge: () -> Badge
    ) {
        self.content = content()
        self.badge = badge()
    }

    var body: some View {
        ZStack(alignment: .topTrailing) {
            content
                .frame(width: 28, height: 28)
            badge
                .offset(x: 2, y: -2)
        }
    }
}

private struct WPFPrimaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.subheadline.weight(.semibold))
            .foregroundStyle(WPFTheme.invertedText)
            .padding(.horizontal, 16)
            .padding(.vertical, 11)
            .background(
                WPFTheme.accent.opacity(configuration.isPressed ? 0.78 : 1),
                in: RoundedRectangle(cornerRadius: 12, style: .continuous)
            )
            .contentShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            .opacity(configuration.isPressed ? 0.9 : 1)
    }
}

private struct WPFSecondaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.subheadline.weight(.semibold))
            .foregroundStyle(WPFTheme.textPrimary)
            .padding(.horizontal, 16)
            .padding(.vertical, 11)
            .background(
                WPFTheme.tertiary.opacity(configuration.isPressed ? 0.72 : 1),
                in: RoundedRectangle(cornerRadius: 12, style: .continuous)
            )
            .overlay {
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .stroke(WPFTheme.border, lineWidth: 0.5)
            }
            .contentShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
    }
}

private struct WPFSelectWorkspaceButtonStyle: ButtonStyle {
    let isSelected: Bool

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.subheadline.weight(.semibold))
            .foregroundStyle(isSelected ? WPFTheme.textPrimary : WPFTheme.invertedText)
            .padding(.horizontal, 16)
            .padding(.vertical, 11)
            .background(
                (isSelected ? WPFTheme.tertiary : WPFTheme.accent)
                    .opacity(configuration.isPressed ? 0.78 : 1),
                in: RoundedRectangle(cornerRadius: 12, style: .continuous)
            )
            .overlay {
                if isSelected {
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .stroke(WPFTheme.border, lineWidth: 0.5)
                }
            }
            .contentShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
    }
}

private struct WPFListRowModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .listRowInsets(EdgeInsets(top: 6, leading: 16, bottom: 6, trailing: 16))
            .listRowSeparator(.hidden)
            .listRowBackground(Color.clear)
    }
}

private extension View {
    func wpfListRow() -> some View {
        modifier(WPFListRowModifier())
    }

    func wpfCardRow() -> some View {
        self
            .padding(14)
            .background(WPFTheme.elevated, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .stroke(WPFTheme.border, lineWidth: 0.5)
            }
            .wpfListRow()
    }
}

struct InboxDirectory {
    fileprivate let workspaces: [WPFWorkspace]
    init(data: String) {
        workspaces = (try? JSONDecoder().decode([WPFWorkspace].self, from: Data(data.utf8))) ?? []
    }
    var names: [String] {
        var existing = Set<String>()
        return (["No Repo"] + workspaces.map(\.name)).filter { existing.insert($0).inserted }
    }
    var projects: [String] {
        var existing = Set<String>()
        return workspaces.flatMap { $0.projects.map(\.name) }.filter { existing.insert($0).inserted }
    }
}

// The inbox and workspace editor read and update the same local records.
struct InboxEditor: View {
    let project: Bool
    @Binding var data: String
    @Binding var selection: String
    @State private var initial = UUID()
    private var records: [WPFWorkspace] { InboxDirectory(data: data).workspaces }
    private var choices: [WPFWorkspace] {
        records.isEmpty ? [WPFWorkspace(id: initial, name: "No Repo", folderPath: "")] : records
    }
    var body: some View {
        if project {
            WPFProjectEditorSheet(workspaces: choices,
                initialWorkspaceID: choices.first(where: { $0.id.uuidString == selection })?.id ?? choices[0].id,
                project: nil, allowsWorkspaceSelection: true, fromInbox: true) { id, value in
                    var items = choices
                    guard let index = items.firstIndex(where: { $0.id == id }) else { return }
                    items[index].projects.append(value)
                    save(items, selected: id)
                }
        } else {
            WPFWorkspaceEditorSheet(workspace: nil) { item in
                save(records + [item], selected: item.id)
            }
        }
    }
    private func save(_ items: [WPFWorkspace], selected: UUID) {
        if let json = try? JSONEncoder().encode(items) {
            data = String(decoding: json, as: UTF8.self)
            selection = selected.uuidString
        }
    }
}
