import SwiftUI
import Foundation
import UIKit

@MainActor
struct IconSession: View {
    struct Option {
        let key, name, preview: String
    }
    struct StateValue {
        let selected: Binding<String>
        let cancel: () -> Void
        let confirm: () -> Void
    }
    static let primary = "AppIcon-Light"
    static let options = [
        Option(key: "testflight", name: "AppIcon-Testflight", preview: "AppIcon-Testflight-iOS-Default-1024x1024"),
        Option(key: "dark", name: "AppIcon-Dark", preview: "AppIcon-Dark-iOS-Default-1024x1024"),
        Option(key: "light", name: "AppIcon-Light", preview: "AppIcon-Light-iOS-Default-1024x1024")
    ]
    @Environment(\.dismiss) private var dismiss
    @State private var selection = UIApplication.shared.alternateIconName ?? IconSession.primary
    @State private var applying = false
    let content: (StateValue) -> AnyView
    init(content: @escaping (StateValue) -> AnyView) { self.content = content }

    func commit() {
        guard !applying else { return }
        let app = UIApplication.shared
        let target = selection == Self.primary ? nil : selection
        guard target != app.alternateIconName else { dismiss(); return }
        guard app.supportsAlternateIcons else {
            selection = app.alternateIconName ?? Self.primary
            print("Alternate icons unavailable")
            return
        }
        applying = true
        app.setAlternateIconName(target) { error in
            Task { @MainActor in
                applying = false
                if let error {
                    selection = UIApplication.shared.alternateIconName ?? Self.primary
                    print(error.localizedDescription)
                } else { dismiss() }
            }
        }
    }
    var body: some View {
        content(StateValue(selected: $selection, cancel: { dismiss() }, confirm: { commit() }))
            .disabled(applying)
            .interactiveDismissDisabled(applying)
    }
}

struct RecoveredDismiss: View {
    @Environment(\.dismiss) private var dismiss
    let glyph: String
    let fontName: String
    let points: CGFloat
    let title: String
    let identifier: String
    var body: some View {
        Button(action: { dismiss() }) {
            Label { Text(verbatim: title) } icon: {
                Text(verbatim: glyph).font(.custom(fontName, size: points))
            }
            .labelStyle(.iconOnly)
        }
        .accessibilityIdentifier(identifier)
    }
}

private struct LocalBindingInternal<Value, Content: View>: View {
    @State var value: Value
    let content: (Binding<Value>) -> Content
    var body: some View { content($value) }
}

@MainActor
func LocalBinding<Value, Content: View>(_ initial: Value, content: @escaping (Binding<Value>) -> Content) -> some View {
    LocalBindingInternal(value: initial, content: content)
}

@main
struct RecoveredApp: App {
    var body: some Scene {
        WindowGroup {
            if let name = ProcessInfo.processInfo.environment["RECOVER_VIEW"], name != "CoreUI" {
                Projection().start(name)
            } else {
                CoreInbox()
            }
        }
    }
}

@MainActor
struct Projection {
    struct Library: Decodable {
        let name, version, license, licenseText: String
    }
    struct Notices: Decodable { let libraries: [Library] }
    static let libraries: [Library] = {
        guard let file = Bundle.main.url(forResource: "acknowledgements", withExtension: "json"),
              let data = try? Data(contentsOf: file),
              let notices = try? JSONDecoder().decode(Notices.self, from: data) else { return [] }
        return notices.libraries
    }()
    var library: Library? = nil
    var title: String? = nil
    var draft: Binding<String>? = nil
    var query = ""
    struct ContextAction {
        let index: Int
        let key, title, glyph: String
    }
    static let actions = [
        ContextAction(index: 0, key: "camera", title: "Camera", glyph: ""),
        ContextAction(index: 1, key: "allPhotos", title: "Photos", glyph: ""),
        ContextAction(index: 2, key: "videos", title: "Videos", glyph: ""),
        ContextAction(index: 3, key: "screenshots", title: "Screenshots", glyph: ""),
        ContextAction(index: 4, key: "files", title: "Files", glyph: ""),
        ContextAction(index: 5, key: "mcpServer", title: "MCP Servers", glyph: "")
    ]
    var files: LocalFiles? = nil
    var item: LocalAttachment? = nil
    var action: ContextAction? = nil
    func withAction(_ value: ContextAction, content: (Projection) -> AnyView) -> AnyView {
        var next = self
        next.action = value
        return content(next)
    }
    func withItem(_ value: LocalAttachment, content: (Projection) -> AnyView) -> AnyView {
        var next = self
        next.item = value
        return content(next)
    }
    func picker(_ view: AnyView) -> AnyView {
        guard let files else { return view }
        return AnyView(view.modifier(AttachmentPickerAdapter(files: files)))
    }
    func thumbnail() -> AnyView {
        guard let item, let image = files?.previews[item.id] else {
            return AnyView(Text(verbatim: item?.name ?? "").lineLimit(1))
        }
        return AnyView(Image(uiImage: image).resizable().scaledToFit())
    }
    func removeAttachment() {
        if let item { files?.remove(item) }
    }
    var iconState: IconSession.StateValue? = nil
    var option: IconSession.Option? = nil
    var iconWidth: CGFloat = 0
    var iconInset: CGFloat { 6.0 }
    var iconRadius: CGFloat { max(0, iconWidth - 2 * iconInset) * 0.2237 }
    var iconSelected: Bool { option?.name == iconState?.selected.wrappedValue }
    func withIconState(_ value: IconSession.StateValue) -> Projection {
        var next = self
        next.iconState = value
        return next
    }
    func forIcon(_ value: IconSession.Option, content: (Projection) -> AnyView) -> AnyView {
        var next = self
        next.option = value
        return content(next)
    }
    func measured(_ width: CGFloat, content: (Projection) -> AnyView) -> AnyView {
        var next = self
        next.iconWidth = width
        return content(next)
    }
    func chooseIcon() {
        if let option, let state = iconState { state.selected.wrappedValue = option.name }
    }
    func withQuery<Content: View>(_ value: String, content: (Projection) -> Content) -> Content {
        var next = self
        next.query = value
        return content(next)
    }
    func withDraft<Content: View>(_ binding: Binding<String>, content: (Projection) -> Content) -> Content {
        var next = self
        next.draft = binding
        return content(next)
    }
    func withLibrary(_ item: Library) -> Projection {
        var next = self
        next.library = item
        return next
    }
    func start(_ name: String) -> AnyView {
        if name == "AcknowledgementsView" { return AnyView(NavigationStack { render(name) }) }
        if name == "AcknowledgementDetailView", let first = Self.libraries.first {
            return withLibrary(first).render(name)
        }
        return render(name)
    }
    var path: [String] = []
    var slots: [AnyView] = []
    var base = AnyView(EmptyView())
    static let environment = ProcessInfo.processInfo.environment
    var diagnostics: Bool { Self.environment["RECOVER_DIAGNOSTICS"] != "0" }

    func placeholder(_ type: String) -> AnyView {
        diagnostics ? AnyView(Text(verbatim: "⟦\(type)⟧")) : AnyView(EmptyView())
    }
    func candidate(_ value: String, _ type: String) -> AnyView {
        Self.environment["RECOVER_CANDIDATES"] == "1" ? AnyView(Text(verbatim: value)) : placeholder(type)
    }
    func slot(_ index: Int) -> AnyView {
        slots.indices.contains(index) ? slots[index] : placeholder("Generic")
    }
    func first(_ key: String, _ fallback: Bool) -> Bool {
        for pair in (Self.environment["RECOVER_BRANCHES"] ?? "").split(separator: ",") {
            let parts = pair.split(separator: "=")
            if parts.count == 2 && parts[0] == key { return parts[1] == "0" }
        }
        if title != nil && key.hasPrefix("EmptyStateView.") { return false }
        if title != nil && key.hasPrefix("SectionHeader.") && fallback { return false }
        if path.contains("ModelsSheet") && key == "MenuSection.3" { return false }
        if path.contains("UnifiedComposerContextSheet") && key == "MenuSection.3" { return false }
        if let item, path.last == "AttachmentTile" {
            switch key {
            case "AttachmentTile.11", "AttachmentTile.125": return item.isImage || item.isMovie
            case "AttachmentTile.12", "AttachmentTile.126": return !item.isMovie
            case "AttachmentTile.36", "AttachmentTile.150": return true
            case "AttachmentTile.30", "AttachmentTile.108", "AttachmentTile.144", "AttachmentTile.222": return false
            default: break
            }
        }
        if path.contains("AcknowledgementsView") || (title != nil && path.contains("MenuCell")) {
            if key == "MenuSection.3" || key == "MenuCell.9" { return false }
            if key.hasPrefix("MenuCellLabel") || key.hasPrefix("MenuCellLeadingItem.") { return false }
        }
        return fallback
    }
    func render(_ name: String, title: String? = nil, slots: [AnyView] = [], base: AnyView = AnyView(EmptyView())) -> AnyView {
        guard path.count < 18, !path.contains(name) else { return placeholder(name) }
        if files == nil && (name == "Composer" || name == "UnifiedComposerContextSheet") {
            return AnyView(LocalFilesScope { store in
                var context = self
                context.files = store
                return context.render(name, title: title, slots: slots, base: base)
            })
        }
        if let action, name == "MenuCellLeadingItem" {
            return AnyView(Text(verbatim: action.glyph).font(.custom("CursorIcons16-Regular", size: 18.0)))
        }
        if (library != nil || self.title != nil) && name == "MenuCellTrailingItems" { return AnyView(EmptyView()) }
        let inherited = ["MenuCellLabelColumn", "MenuCellLabelRow"].contains(name) ? self.title : nil
        let next = Projection(library: library, title: title ?? inherited, draft: draft,
                              files: files, item: item, action: action,
                              iconState: iconState, option: option, iconWidth: iconWidth,
                              path: path + [name], slots: slots, base: base)
        switch name {
        case "ContentView": return Reflected0.n0(next)
        case "InAppSwitchPromptModifier": return Reflected1.n0(next)
        case "cursor_iosApp": return Reflected2.n0(next)
        case "RootView": return Reflected3.n0(next)
        case "EnabledAppRootView": return Reflected4.n0(next)
        case "AuthenticatedRootView": return Reflected5.n0(next)
        case "ForceUpdateRootModifier": return Reflected6.n0(next)
        case "TeamSwitchingOverlay": return Reflected7.n0(next)
        case "AuthenticationView": return Reflected8.n0(next)
        case "TeamResolutionLoadingView": return Reflected9.n0(next)
        case "AppIconPickerRow": return Reflected10.n0(next)
        case "AppIconPickerSheet": return AnyView(IconSession { session in Reflected11.n0(next.withIconState(session)) })
        case "AppIconTile": return Reflected12.n0(next)
        case "AppIconPreviewImage": return Reflected13.n0(next)
        case "IntuneEnrollmentGateView": return Reflected14.n0(next)
        case "IntuneSignInDetails": return Reflected15.n0(next)
        case "IntuneSettingsSection": return Reflected16.n0(next)
        case "RemoteControlNuxPresenter": return Reflected17.n0(next)
        case "RemoteControlNuxView": return Reflected18.n0(next)
        case "RemoteControlNuxNoComputerStep": return Reflected19.n0(next)
        case "RemoteControlNuxWelcomeStep": return Reflected20.n0(next)
        case "RemoteControlNuxStepLayout": return Reflected21.n0(next)
        case "RemoteControlNuxPoint": return Reflected22.n0(next)
        case "RemoteControlNuxButton": return Reflected23.n0(next)
        case "RemoteControlArtifactFileSheet": return Reflected24.n0(next)
        case "RemoteControlArtifactQuickLook": return Reflected25.n0(next)
        case "RemoteControlPairingHero": return Reflected26.n0(next)
        case "Line": return Reflected27.n0(next)
        case "RemoteControlTrustPendingView": return Reflected28.n0(next)
        case "RemoteControlConversationView": return Reflected29.n0(next)
        case "RemoteControlDestinationView": return Reflected30.n0(next)
        case "RemoteControlAuthorizationPage": return Reflected31.n0(next)
        case "RemoteControlConversationPlaceholder": return Reflected32.n0(next)
        case "RemoteControlSessionListView": return Reflected33.n0(next)
        case "RemoteControlComputerNotFoundView": return Reflected34.n0(next)
        case "RemoteControlLinkUnableToPairView": return Reflected35.n0(next)
        case "RemoteControlNoticeStrip": return Reflected36.n0(next)
        case "RemoteControlActionFailureAlert": return Reflected37.n0(next)
        case "RemoteControlChildComposerHost": return Reflected38.n0(next)
        case "RemoteControlSessionRow": return Reflected39.n0(next)
        case "ConfigurableSheetHostModifier": return Reflected40.n0(next)
        case "ConfigurableSheetCoverageProbe": return Reflected41.n0(next)
        case "ConfigurableSheetView": return Reflected42.n0(next)
        case "ConfigurableSheetHero": return Reflected43.n0(next)
        case "PortalWebViewSheet": return Reflected44.n0(next)
        case "BlockerActionPresenters": return Reflected45.n0(next)
        case "AddWorkspaceSheet": return Reflected46.n0(next)
        case "AgentActionMenu": return Reflected47.n0(next)
        case "AgentCell": return Reflected48.n0(next)
        case "AgentListRowHighlightModifier": return Reflected49.n0(next)
        case "AgentListRowBackground": return Reflected50.n0(next)
        case "AgentRowSelectionBackground": return Reflected51.n0(next)
        case "AgentConversationView": return Reflected52.n0(next)
        case "NavigationTransitionAnchor": return Reflected53.n0(next)
        case "AgentInspectorPanel": return Reflected54.n0(next)
        case "AgentInspectorHeader": return Reflected55.n0(next)
        case "AgentInspectorDemosGrid": return Reflected56.n0(next)
        case "AgentInspectorPullRequestRow": return Reflected57.n0(next)
        case "AgentLeadingIcon": return Reflected58.n0(next)
        case "AgentMetadataSheet": return Reflected59.n0(next)
        case "CopyableMetadataValueModifier": return Reflected60.n0(next)
        case "AgentPreviewCard": return Reflected61.n0(next)
        case "AgentRowTimestamp": return Reflected62.n0(next)
        case "AgentSection": return Reflected63.n0(next)
        case "InboxLoadMoreRow": return Reflected64.n0(next)
        case "AgentStatusView": return Reflected65.n0(next)
        case "AgentStatusGlyph": return Reflected66.n0(next)
        case "AgentThumbnail": return Reflected67.n0(next)
        case "DiffStatBlocks": return Reflected68.n0(next)
        case "DesktopPreviewTitleBar": return Reflected69.n0(next)
        case "AgentTile": return Reflected70.n0(next)
        case "AgentTileRow": return Reflected71.n0(next)
        case "AgentVoiceCallChip": return Reflected72.n0(next)
        case "ConversationLoadingOverlay": return Reflected73.n0(next)
        case "ConversationLoadingInstaller": return Reflected74.n0(next)
        case "ConversationReadCursorObserver": return Reflected75.n0(next)
        case "SideChatStatusObserver": return Reflected76.n0(next)
        case "ConversationStoreScenePhaseObserver": return Reflected77.n0(next)
        case "CustomizeSheet": return Reflected78.n0(next)
        case "EditProjectSheet": return Reflected79.n0(next)
        case "WorkspaceFilterSheet": return Reflected80.n0(next)
        case "FilterDetailSheet": return Reflected81.n0(next)
        case "InboxProjectsSection": return Reflected82.n0(next)
        case "NewProjectSheet": return Reflected83.n0(next)
        case "NewProjectRepoPicker": return Reflected84.n0(next)
        case "ProjectColorSwatches": return Reflected85.n0(next)
        case "ProjectIdentityHero": return Reflected86.n0(next)
        case "ProjectInvitePresentation": return Reflected87.n0(next)
        case "ProjectInviteBadge": return Reflected88.n0(next)
        case "ProjectInviteRow": return Reflected89.n0(next)
        case "ReceivedProjectInviteSheet": return Reflected90.n0(next)
        case "ProjectInviteSheet": return Reflected91.n0(next)
        case "ProjectInviteChipView": return Reflected92.n0(next)
        case "ProjectInviteCandidateRow": return Reflected93.n0(next)
        case "ProjectPeopleListView": return Reflected94.n0(next)
        case "ProjectPeopleSection": return Reflected95.n0(next)
        case "ProjectPersonRow": return Reflected96.n0(next)
        case "ProjectPeopleActionRow": return Reflected97.n0(next)
        case "ProjectSectionRowContextMenu": return Reflected98.n0(next)
        case "ProjectSectionHeaderContextMenu": return Reflected99.n0(next)
        case "ProjectTaskDetailView": return Reflected100.n0(next)
        case "ProjectTaskDetailContent": return Reflected101.n0(next)
        case "ProjectTaskDetailHeader": return Reflected102.n0(next)
        case "ProjectTaskDetailLinkRow": return Reflected103.n0(next)
        case "ProjectTaskDetailFact": return Reflected104.n0(next)
        case "ProjectTaskTagChip": return Reflected105.n0(next)
        case "ProjectTaskRow": return Reflected106.n0(next)
        case "ProjectTaskOwnerAvatar": return Reflected107.n0(next)
        case "ProjectTaskLinkChip": return Reflected108.n0(next)
        case "ProjectTasksList": return Reflected109.n0(next)
        case "ProjectTasksRefreshBanner": return Reflected110.n0(next)
        case "ProjectTaskSectionView": return Reflected111.n0(next)
        case "ProjectTasksDoneGroup": return Reflected112.n0(next)
        case "ProjectTasksSheet": return Reflected113.n0(next)
        case "ProjectTasksContent": return Reflected114.n0(next)
        case "ProjectTasksSkeleton": return Reflected115.n0(next)
        case "ProjectTasksEmptyState": return Reflected116.n0(next)
        case "ProjectTasksErrorState": return Reflected117.n0(next)
        case "ProjectWorkerActivityIcon": return Reflected118.n0(next)
        case "ProjectWorkersSheet": return Reflected119.n0(next)
        case "ProjectsArrivalAnimation": return Reflected120.n0(next)
        case "AgentMachineBadgeView": return Reflected121.n0(next)
        case "RuntimeLocationIcon": return Reflected122.n0(next)
        case "SearchSheet": return Reflected123.n0(next)
        case "SearchResultsList": return Reflected124.n0(next)
        case "SearchEmptyState": return Reflected125.n0(next)
        case "SideChatsSheet": return Reflected126.n0(next)
        case "StartupWarningCard": return Reflected127.n0(next)
        case "ChatBottomBlur": return Reflected128.n0(next)
        case "ChatBottomBandSurface": return Reflected129.n0(next)
        case "ChatBottomBackdropBlur": return Reflected130.n0(next)
        case "ChatEndCard": return Reflected131.n0(next)
        case "ChatEventLine": return Reflected132.n0(next)
        case "ChatHistorySkeleton": return Reflected133.n0(next)
        case "SkeletonTurn": return Reflected134.n0(next)
        case "ChatLayoutView": return Reflected135.n0(next)
        case "ChatLoadingPlaceholder": return Reflected136.n0(next)
        case "ChatMessageList": return Reflected137.n0(next)
        case "ChatSubagentNavigation": return Reflected138.n0(next)
        case "ChatRowContent": return Reflected139.n0(next)
        case "AssistantReplyRow": return Reflected140.n0(next)
        case "EarlierTurnsRow": return Reflected141.n0(next)
        case "ToolStatusLine": return Reflected142.n0(next)
        case "LiveWorkedSection": return Reflected143.n0(next)
        case "ToolCallRow": return Reflected144.n0(next)
        case "ServerNoticeRow": return Reflected145.n0(next)
        case "SimulatedContextRow": return Reflected146.n0(next)
        case "ReplyCopyButton": return Reflected147.n0(next)
        case "TurnEndedAtLabel": return Reflected148.n0(next)
        case "ToolDetailRow": return Reflected149.n0(next)
        case "EditDiffStatsBadge": return Reflected150.n0(next)
        case "ReadOnlyScrollToLatestDock": return Reflected151.n0(next)
        case "ChatScrollToLatestButton": return Reflected152.n0(next)
        case "ChatTableOfContentsOverlay": return Reflected153.n0(next)
        case "ShowAllSheet": return Reflected154.n0(next)
        case "ComputerUseReplayView": return Reflected155.n0(next)
        case "ComputerUseCursorView": return Reflected156.n0(next)
        case "ConversationTerminalErrorView": return Reflected157.n0(next)
        case "EnvSetupActionsCard": return Reflected158.n0(next)
        case "ActionRow": return Reflected159.n0(next)
        case "WorkerFileSheet": return Reflected160.n0(next)
        case "LocallyEditedFileSheet": return Reflected161.n0(next)
        case "LocallyEditedFilePage": return Reflected162.n0(next)
        case "McpAuthCard": return Reflected163.n0(next)
        case "ChatCellActionButton": return Reflected164.n0(next)
        case "ChatCellControlButton": return Reflected165.n0(next)
        case "ChatCellTapArea": return Reflected166.n0(next)
        case "MessageReactionLiftHost": return Reflected167.n0(next)
        case "ReactionEmojiKeyboardField": return Reflected168.n0(next)
        case "MessageSelectTextSheet": return Reflected169.n0(next)
        case "MessageLiftMenuOverlay": return Reflected170.n0(next)
        case "MessageReactionsRow": return Reflected171.n0(next)
        case "MessageReactionPill": return Reflected172.n0(next)
        case "ReactionPillCapsule": return Reflected173.n0(next)
        case "TodoCard": return Reflected174.n0(next)
        case "PlanTodoMenuCell": return Reflected175.n0(next)
        case "PlanTodoListView": return Reflected176.n0(next)
        case "PlanTodoRow": return Reflected177.n0(next)
        case "PlanTodoStatusMarker": return Reflected178.n0(next)
        case "PlanDetailContent": return Reflected179.n0(next)
        case "PlanDetailTodoList": return Reflected180.n0(next)
        case "PlanDetailSheet": return Reflected181.n0(next)
        case "PlanBuildButton": return Reflected182.n0(next)
        case "PlanTrayCard": return Reflected183.n0(next)
        case "PlanTrayContent": return Reflected184.n0(next)
        case "ProjectCoordinatorStatusRow": return Reflected185.n0(next)
        case "QuestionnaireAnswerCard": return Reflected186.n0(next)
        case "QuestionnaireAnswerLabel": return Reflected187.n0(next)
        case "SendMessageCardImageTiles": return Reflected188.n0(next)
        case "SendMessageCardImageTile": return Reflected189.n0(next)
        case "SendMessageCardImage": return Reflected190.n0(next)
        case "SendMessageCardQuestionView": return Reflected191.n0(next)
        case "SendMessageCardOptionElement": return Reflected192.n0(next)
        case "SendMessageCardRecommendedTag": return Reflected193.n0(next)
        case "SendMessageCardRow": return Reflected194.n0(next)
        case "SendMessageCardMarker": return Reflected195.n0(next)
        case "SendMessageCardView": return Reflected196.n0(next)
        case "SendMessageCardCross": return Reflected197.n0(next)
        case "SubagentCard": return Reflected198.n0(next)
        case "SubagentListRow": return Reflected199.n0(next)
        case "SubagentConversationView": return Reflected200.n0(next)
        case "ToolDetailView": return Reflected201.n0(next)
        case "TurnChangesSheet": return Reflected202.n0(next)
        case "PlanBuildBubble": return Reflected203.n0(next)
        case "QuickActionBubble": return Reflected204.n0(next)
        case "UserMessageBubble": return Reflected205.n0(next)
        case "ChatAttachmentTile": return Reflected206.n0(next)
        case "ChatSelectionChip": return Reflected207.n0(next)
        case "UserMessageFullTextSheet": return Reflected208.n0(next)
        case "FullTextView": return Reflected209.n0(next)
        case "AppDisabledView": return Reflected210.n0(next)
        case "AppDisabledSwitchTeamButton": return Reflected211.n0(next)
        case "ArtifactCarousel": return Reflected212.n0(next)
        case "ArtifactGalleryView": return Reflected213.n0(next)
        case "AttachmentTile": return Reflected214.n0(next)
        case "Chip": return Reflected215.n0(next)
        case "QuickActionPill": return Reflected216.n0(next)
        case "ChatImageActionsModifier": return Reflected217.n0(next)
        case "ChatImageViewer": return Reflected218.n0(next)
        case "ChatImageMenu": return Reflected219.n0(next)
        case "ChipScrollRowModifier": return Reflected220.n0(next)
        case "ConversationCardOverflowRow": return Reflected221.n0(next)
        case "ConversationCard": return Reflected222.n0(next)
        case "ConversationCardCollapseRow": return Reflected223.n0(next)
        case "ForceUpdateSheet": return Reflected224.n0(next)
        case "IconColorPickerSheet": return Reflected225.n0(next)
        case "CyclingRepoCellView": return Reflected226.n0(next)
        case "ViewTitle": return Reflected227.n0(next)
        case "ActivityShareSheet": return Reflected228.n0(next)
        case "MediaLightbox": return Reflected229.n0(next)
        case "NavigationBarFade": return Reflected230.n0(next)
        case "UnavailableMediaTile": return Reflected231.n0(next)
        case "ZoomableImageView": return Reflected232.n0(next)
        case "NavigationBarAlpha": return Reflected233.n0(next)
        case "MediaLoadFailureView": return Reflected234.n0(next)
        case "ZoomableImageScrollView": return Reflected235.n0(next)
        case "PlanReadyGlyph": return Reflected236.n0(next)
        case "PlanReadyLabel": return Reflected237.n0(next)
        case "RemoteControlComputerCell": return Reflected238.n0(next)
        case "RemoteControlStatusDot": return Reflected239.n0(next)
        case "ShinyText": return Reflected240.n0(next)
        case "TruncationFadeModifier": return Reflected241.n0(next)
        case "WindowReader": return Reflected242.n0(next)
        case "SafeAreaBarDriftHealer": return Reflected243.n0(next)
        case "WorkspaceFolderCell": return Reflected244.n0(next)
        case "BranchPickerSheet": return Reflected245.n0(next)
        case "BranchPickerContent": return Reflected246.n0(next)
        case "BuyCreditsSheet": return Reflected247.n0(next)
        case "CameraImagePicker": return Reflected248.n0(next)
        case "BuyCreditsOnWebNotice": return Reflected249.n0(next)
        case "BuyCreditsAddressField": return Reflected250.n0(next)
        case "SelectableAddressText": return Reflected251.n0(next)
        case "BlockingCommunicationPanel": return Reflected252.n0(next)
        case "CommunicationContent": return Reflected253.n0(next)
        case "RetryCountdownLabel": return Reflected254.n0(next)
        case "CommunicationHeader": return Reflected255.n0(next)
        case "CommunicationDismissButton": return Reflected256.n0(next)
        case "Composer": return Reflected257.n0(next)
        case "AgentModelIndicator": return Reflected258.n0(next)
        case "ComposerSlashCatalogLifecycleModifier": return Reflected259.n0(next)
        case "ComposerCatalogObserversModifier": return Reflected260.n0(next)
        case "ComposerStartupTasksModifier": return Reflected261.n0(next)
        case "SpokenTextDraftBridge": return Reflected262.n0(next)
        case "RecordingTranscriptBridge": return Reflected263.n0(next)
        case "ComposerDraftObserversModifier": return Reflected264.n0(next)
        case "ComposerFocusAndSheetObserversModifier": return Reflected265.n0(next)
        case "ComposerFeedbackModifier": return Reflected266.n0(next)
        case "ComposerAppearanceModifier": return Reflected267.n0(next)
        case "ComposerRootSheetsModifier": return Reflected268.n0(next)
        case "ComposerAccessory": return Reflected269.n0(next)
        case "ComposerAgentMentionMenu": return Reflected270.n0(next)
        case "ComposerAttachmentsView": return Reflected271.n0(next)
        case "BlurFadeTransition": return Reflected272.n0(next)
        case "ComposerHost": return Reflected273.n0(next)
        case "ComposerHostBar": return Reflected274.n0(next)
        case "AcceptComposerImageDropsModifier": return Reflected275.n0(next)
        case "ComposerLiveTranscriptCaption": return Reflected276.n0(next)
        case "ComposerOsPill": return Reflected277.n0(next)
        case "OsPickerSheet": return Reflected278.n0(next)
        case "ComposerRecoveryControls": return Reflected279.n0(next)
        case "ComposerSlashPillBar": return Reflected280.n0(next)
        case "ComposerStack": return Reflected281.n0(next)
        case "VoiceCallCardSlot": return Reflected282.n0(next)
        case "ComposerVoiceCallGlyph": return Reflected283.n0(next)
        case "ComposerSubmitButton": return Reflected284.n0(next)
        case "DictationReadout": return Reflected285.n0(next)
        case "DictationStopGlyph": return Reflected286.n0(next)
        case "ComposerTray": return Reflected287.n0(next)
        case "ComposerUsageReadout": return Reflected288.n0(next)
        case "CreateRepoSheet": return Reflected289.n0(next)
        case "FloatingComposerModifier": return Reflected290.n0(next)
        case "FloatingComposerContextRegistration": return Reflected291.n0(next)
        case "ScreenSideInsetReader": return Reflected292.n0(next)
        case "GitHubRepoAccessNote": return Reflected293.n0(next)
        case "MCPServersView": return Reflected294.n0(next)
        case "ModelsSheet": return Reflected295.n0(next)
        case "RemoveFromPickerMenu": return Reflected296.n0(next)
        case "ModelConfigurationView": return Reflected297.n0(next)
        case "MultiRepoEnvironmentReposSheet": return Reflected298.n0(next)
        case "NavigationPopProgressObserver": return Reflected299.n0(next)
        case "PasteAwareTextView": return Reflected300.n0(next)
        case "PendingFollowupsSheet": return Reflected301.n0(next)
        case "PullRequestsSheet": return Reflected302.n0(next)
        case "PullRequestMenuRow": return Reflected303.n0(next)
        case "QuickActionBar": return Reflected304.n0(next)
        case "RemoteControlEnableContent": return Reflected305.n0(next)
        case "RepoMenuLabel": return Reflected306.n0(next)
        case "RepoPickerSheet": return Reflected307.n0(next)
        case "LogicalEnvironmentTreeConnector": return Reflected308.n0(next)
        case "RuntimeSheet": return Reflected309.n0(next)
        case "RuntimeStateSection": return Reflected310.n0(next)
        case "ScreenshotsView": return Reflected311.n0(next)
        case "SelectablePhotoItem": return Reflected312.n0(next)
        case "PhotoSelectionActions": return Reflected313.n0(next)
        case "SlashCommandDetailSheet": return Reflected314.n0(next)
        case "SlashCommandSheet": return Reflected315.n0(next)
        case "SpendLimitSheet": return Reflected316.n0(next)
        case "SpendLimitSlider": return Reflected317.n0(next)
        case "SubmissionErrorAlert": return Reflected318.n0(next)
        case "ModelRefusalAddressSheet": return Reflected319.n0(next)
        case "UnifiedComposerContextSheet": return next.picker(Reflected320.n0(next))
        case "ContextSheetFeedbackOverlay": return Reflected321.n0(next)
        case "VercelPublishSheet": return Reflected322.n0(next)
        case "WaveformBarsView": return Reflected323.n0(next)
        case "PlanUsageView": return Reflected324.n0(next)
        case "IncludedUsageRow": return Reflected325.n0(next)
        case "ProfileAccountsSection": return Reflected326.n0(next)
        case "ProfileActivityHeatmap": return Reflected327.n0(next)
        case "ProfileAgentsSection": return Reflected328.n0(next)
        case "ProfileChartWithScrubHeadroom": return Reflected329.n0(next)
        case "ProfileChartKeylines": return Reflected330.n0(next)
        case "ProfileChartEmptyState": return Reflected331.n0(next)
        case "ProfileChartScrubLabel": return Reflected332.n0(next)
        case "ProfileChartYAxisFigure": return Reflected333.n0(next)
        case "ProfileHeaderView": return Reflected334.n0(next)
        case "ProfileStatTile": return Reflected335.n0(next)
        case "ProfileTeamSection": return Reflected336.n0(next)
        case "ProfileTokensSection": return Reflected337.n0(next)
        case "StoreSubscriptionCancellationReminderCard": return Reflected338.n0(next)
        case "UnifyPendingMergeCard": return Reflected339.n0(next)
        case "UnifyPendingMergeUnknownNotice": return Reflected340.n0(next)
        case "UserProfileSheet": return Reflected341.n0(next)
        case "ProfileUsageSection": return Reflected342.n0(next)
        case "ProfileAccountActionsSection": return Reflected343.n0(next)
        case "ProfileFeedbackOverlay": return Reflected344.n0(next)
        case "ProfileAppVersionFooter": return Reflected345.n0(next)
        case "ExecApprovalContent": return Reflected346.n0(next)
        case "HostAskFooter": return Reflected347.n0(next)
        case "McpElicitationContent": return Reflected348.n0(next)
        case "RemoteControlHostAskSheet": return Reflected349.n0(next)
        case "AcknowledgementsView": return Reflected350.n0(next)
        case "AcknowledgementDetailView": return Reflected351.n0(next)
        case "DeleteAccountRow": return Reflected352.n0(next)
        case "VoiceCallReturnChip": return Reflected353.n0(next)
        case "VoiceCallBar": return Reflected354.n0(next)
        case "VoiceCallInputWaveform": return Reflected355.n0(next)
        case "VoiceCallCard": return Reflected356.n0(next)
        case "VoiceCallTranscriptSheet": return Reflected357.n0(next)
        case "VoiceCallSheetTranscript": return Reflected358.n0(next)
        case "VoiceCallFeedbackSheetHost": return Reflected359.n0(next)
        case "VoiceCallFeedbackSheet": return Reflected360.n0(next)
        case "VoiceCallSettingsMenu": return Reflected361.n0(next)
        case "VoiceCallTranscript": return Reflected362.n0(next)
        case "AgentChatView": return Reflected363.n0(next)
        case "AgentsSidebarView": return Reflected364.n0(next)
        case "AgentsSplitView": return Reflected365.n0(next)
        case "SourceFilterRefetchModifier": return Reflected366.n0(next)
        case "HingeSeamModifier": return Reflected367.n0(next)
        case "InboxOverviewDestinationView": return Reflected368.n0(next)
        case "InboxOverviewPane": return Reflected369.n0(next)
        case "InboxOverviewComposerHost": return Reflected370.n0(next)
        case "InboxOverviewAgentList": return Reflected371.n0(next)
        case "SplitViewSidebarOverlayReader": return Reflected372.n0(next)
        case "AgentDetailView": return Reflected373.n0(next)
        case "AgentsView": return Reflected374.n0(next)
        case "ConnectSourceControlSheet": return Reflected375.n0(next)
        case "InboxWorkspaceFooterRowView": return Reflected376.n0(next)
        case "InboxRemoteControlRows": return Reflected377.n0(next)
        case "InboxRemoteControlRefresh": return Reflected378.n0(next)
        case "RemoteControlRevokeAlerts": return Reflected379.n0(next)
        case "InboxStatusTileGrid": return Reflected380.n0(next)
        case "InboxTile": return Reflected381.n0(next)
        case "InboxView": return Reflected382.n0(next)
        case "ScmSetupEmptyState": return Reflected383.n0(next)
        case "ScmSetupIllustration": return Reflected384.n0(next)
        case "CommerceWebviewOverlayBackButton": return Reflected385.n0(next)
        case "CommerceWebviewPaywallView": return Reflected386.n0(next)
        case "CommerceWebviewPaywallRepresentable": return Reflected387.n0(next)
        case "PortalWebView": return Reflected388.n0(next)
        case "PortalWebViewRepresentable": return Reflected389.n0(next)
        case "CommerceUnifyFinishingView": return Reflected390.n0(next)
        case "IAPPaywallView": return Reflected391.n0(next)
        case "PurchaseSuccessView": return Reflected392.n0(next)
        case "PlanCard": return Reflected393.n0(next)
        case "LegacyIAPManagementView": return Reflected394.n0(next)
        case "StoreSwitchUnavailableAlert": return Reflected395.n0(next)
        case "StorePurchaseOnAnotherAccountAlert": return Reflected396.n0(next)
        case "PlanActivePaidConfirmationAlert": return Reflected397.n0(next)
        case "PlanLoadFailedAlert": return Reflected398.n0(next)
        case "ManageOnWebAlert": return Reflected399.n0(next)
        case "CropOverlay": return Reflected400.n0(next)
        case "DrawingOverlay": return Reflected401.n0(next)
        case "CommentMarker": return Reflected402.n0(next)
        case "DraggableCommentMarker": return Reflected403.n0(next)
        case "CommentMarkersOverlay": return Reflected404.n0(next)
        case "MarkupEditor": return Reflected405.n0(next)
        case "MarkupToolPicker": return Reflected406.n0(next)
        case "CommentInput": return Reflected407.n0(next)
        case "MarkupTopBar": return Reflected408.n0(next)
        case "MarkupEditorModifier": return Reflected409.n0(next)
        case "MarkupImageCanvas": return Reflected410.n0(next)
        case "CheckDetailView": return Reflected411.n0(next)
        case "ChecksSandbox": return Reflected412.n0(next)
        case "ChecksView": return Reflected413.n0(next)
        case "CommitsView": return Reflected414.n0(next)
        case "DeepLinkedPullRequestReviewView": return Reflected415.n0(next)
        case "DeploymentsList": return Reflected416.n0(next)
        case "DiscussionThreadRowDivider": return Reflected417.n0(next)
        case "DiscussionAvatarColumn": return Reflected418.n0(next)
        case "DiscussionCommentHeader": return Reflected419.n0(next)
        case "DiscussionCommentView": return Reflected420.n0(next)
        case "DiscussionManagedActionButtons": return Reflected421.n0(next)
        case "DiscussionCommitRow": return Reflected422.n0(next)
        case "DiscussionDayHeader": return Reflected423.n0(next)
        case "DiscussionRepliesSheet": return Reflected424.n0(next)
        case "DiscussionReviewRow": return Reflected425.n0(next)
        case "DiscussionSection": return Reflected426.n0(next)
        case "DiscussionDaySectionsList": return Reflected427.n0(next)
        case "DiscussionDayColumn": return Reflected428.n0(next)
        case "DiscussionGroupColumn": return Reflected429.n0(next)
        case "DiscussionItemRow": return Reflected430.n0(next)
        case "DiscussionCommandeeredRow": return Reflected431.n0(next)
        case "DiscussionSnippet": return Reflected432.n0(next)
        case "DiscussionThreadRow": return Reflected433.n0(next)
        case "DiscussionTopLevelCommentRow": return Reflected434.n0(next)
        case "FileDetailsPlaceholder": return Reflected435.n0(next)
        case "FileSection": return Reflected436.n0(next)
        case "LazyNativeDiffSectionBody": return Reflected437.n0(next)
        case "FileSectionSkeleton": return Reflected438.n0(next)
        case "NativeDiffFileView": return Reflected439.n0(next)
        case "NativeDiffRenderer": return Reflected440.n0(next)
        case "PierreDiffWebView": return Reflected441.n0(next)
        case "_PierreDiffBridge": return Reflected442.n0(next)
        case "PotentialIssuesSheet": return Reflected443.n0(next)
        case "TakeOverPullRequestConfirmation": return Reflected444.n0(next)
        case "PullRequestReviewDestinationView": return Reflected445.n0(next)
        case "PullRequestReviewSheet": return Reflected446.n0(next)
        case "PullRequestReviewComposer": return Reflected447.n0(next)
        case "ReviewDescriptionSection": return Reflected448.n0(next)
        case "UntrustedProviderMarkdownText": return Reflected449.n0(next)
        case "ConfirmUntrustedMarkdownLinksModifier": return Reflected450.n0(next)
        case "ReviewDiffCard": return Reflected451.n0(next)
        case "ReviewDiffBody": return Reflected452.n0(next)
        case "MissingDiffBody": return Reflected453.n0(next)
        case "OversizedDiffBody": return Reflected454.n0(next)
        case "ReviewHeader": return Reflected455.n0(next)
        case "ReviewBranchMetadataView": return Reflected456.n0(next)
        case "ReviewOpenedByRow": return Reflected457.n0(next)
        case "ReviewView": return Reflected458.n0(next)
        case "ReviewerFacepile": return Reflected459.n0(next)
        case "ReviewersView": return Reflected460.n0(next)
        case "ReviewerCommentsView": return Reflected461.n0(next)
        case "ReviewerList": return Reflected462.n0(next)
        case "ReviewerRow": return Reflected463.n0(next)
        case "ReviewerCommentCount": return Reflected464.n0(next)
        case "StatusCard": return Reflected465.n0(next)
        case "CompactReadyRow": return Reflected466.n0(next)
        case "StatusRow": return Reflected467.n0(next)
        case "ReviewerSummaryRow": return Reflected468.n0(next)
        case "MergedByRow": return Reflected469.n0(next)
        case "PotentialIssuesRow": return Reflected470.n0(next)
        case "MergeQueueRow": return Reflected471.n0(next)
        case "MergeQueueChecksRow": return Reflected472.n0(next)
        case "PotentialIssuesBadge": return Reflected473.n0(next)
        case "ActionRequiredChecksRow": return Reflected474.n0(next)
        case "ApprovalRequirementRow": return Reflected475.n0(next)
        case "SuccessCheckBadge": return Reflected476.n0(next)
        case "FailingChecksList": return Reflected477.n0(next)
        case "StatusEmptyState": return Reflected478.n0(next)
        case "AvatarView": return Reflected479.n0(next)
        case "Pile": return Reflected480.n0(next)
        case "Facepile": return Reflected481.n0(next)
        case "OverlayedAvatar": return Reflected482.n0(next)
        case "CodeBlockView": return Reflected483.n0(next)
        case "CursorContentBlockView": return Reflected484.n0(next)
        case "HighlightedCodeBlock": return Reflected485.n0(next)
        case "InlineTextReferenceCard": return Reflected486.n0(next)
        case "InlineVisualizationPlaceholderCard": return Reflected487.n0(next)
        case "MarkdownDetailsDisclosure": return Reflected488.n0(next)
        case "AdaptiveInlineMediaFrame": return Reflected489.n0(next)
        case "MarkdownMediaTile": return Reflected490.n0(next)
        case "MarkdownMediaRow": return Reflected491.n0(next)
        case "InlineArtifactVideoTile": return Reflected492.n0(next)
        case "InlineArtifactImageTile": return Reflected493.n0(next)
        case "InlineRemoteImageTile": return Reflected494.n0(next)
        case "InlineRemoteSizedImage": return Reflected495.n0(next)
        case "MarkdownPreviewCardView": return Reflected496.n0(next)
        case "MarkdownProseView": return Reflected497.n0(next)
        case "MarkdownProseTextViewRepresentable": return Reflected498.n0(next)
        case "MarkdownTableBlock": return Reflected499.n0(next)
        case "MarkdownText": return Reflected500.n0(next)
        case "MermaidBlock": return Reflected501.n0(next)
        case "MermaidLiveView": return Reflected502.n0(next)
        case "MermaidFullScreenView": return Reflected503.n0(next)
        case "VisualizationBlockView": return Reflected504.n0(next)
        case "ArtifactImageView": return Reflected505.n0(next)
        case "ArtifactMediaImage": return Reflected506.n0(next)
        case "ArtifactPlayBadge": return Reflected507.n0(next)
        case "ArtifactThumbnailTile": return Reflected508.n0(next)
        case "ArtifactVideoSplashImage": return Reflected509.n0(next)
        case "SyntaxHighlightedText": return Reflected510.n0(next)
        case "HostInteractionSheetFrame": return Reflected511.n0(next)
        case "MultipleChoiceOption": return Reflected512.n0(next)
        case "MultipleChoiceLetter": return Reflected513.n0(next)
        case "QuestionnaireContent": return Reflected514.n0(next)
        case "QuestionView": return Reflected515.n0(next)
        case "CardToolbarTitle": return Reflected516.n0(next)
        case "CardToolbar": return Reflected517.n0(next)
        case "ChecksProgressRing": return Reflected518.n0(next)
        case "CircleIconButton": return Reflected519.n0(next)
        case "CircleIconDisc": return Reflected520.n0(next)
        case "ContainedIcon": return Reflected521.n0(next)
        case "ContainedIconChip": return Reflected522.n0(next)
        case "CursorButton": return Reflected523.n0(next)
        case "CursorCheckmarkIcon": return Reflected524.n0(next)
        case "CursorIconButton": return Reflected525.n0(next)
        case "CursorIconView": return Reflected526.n0(next)
        case "CursorTextButton": return Reflected527.n0(next)
        case "CursorToolbarItem": return Reflected528.n0(next)
        case "MotionAwareProgressView": return Reflected529.n0(next)
        case "DelayedSpinner": return Reflected530.n0(next)
        case "Diff": return Reflected531.n0(next)
        case "EdgeFadeScrollView": return Reflected532.n0(next)
        case "ElevatedCard": return Reflected533.n0(next)
        case "EmptyStateView": return Reflected534.n0(next)
        case "StateDrivenFeedbackModifier": return Reflected535.n0(next)
        case "FeedbackOverlayModifier": return Reflected536.n0(next)
        case "FeedbackPill": return Reflected537.n0(next)
        case "FeedbackView": return Reflected538.n0(next)
        case "BlurTransitionModifier": return Reflected539.n0(next)
        case "FileCardHairline": return Reflected540.n0(next)
        case "FileCardHeader": return Reflected541.n0(next)
        case "FileCardDisclosureChevron": return Reflected542.n0(next)
        case "FileCardHeaderLabel": return Reflected543.n0(next)
        case "FileCardGeneratedBadge": return Reflected544.n0(next)
        case "FileCardMenu": return Reflected545.n0(next)
        case "FilterPillBar": return Reflected546.n0(next)
        case "FilterPillHeaderModifier": return Reflected547.n0(next)
        case "FilterPillHeaderBackground": return Reflected548.n0(next)
        case "GothicFontModifier": return Reflected549.n0(next)
        case "GameOfLifeMetalView": return Reflected550.n0(next)
        case "GradientMask": return Reflected551.n0(next)
        case "GradientMaskModifier": return Reflected552.n0(next)
        case "InlineLoadingRow": return Reflected553.n0(next)
        case "PressScaleStyle": return Reflected554.n0(next)
        case "DelayedPressScaleStyle": return Reflected555.n0(next)
        case "DelayedPressScaleContent": return Reflected556.n0(next)
        case "PressScaleContent": return Reflected557.n0(next)
        case "PointerHoverHighlightModifier": return Reflected558.n0(next)
        case "HoverEffectHost": return Reflected559.n0(next)
        case "InheritedPointerHoverModifier": return Reflected560.n0(next)
        case "ConditionalPointerHoverModifier": return Reflected561.n0(next)
        case "LandscapeRotationGateModifier": return Reflected562.n0(next)
        case "LaneBadge": return Reflected563.n0(next)
        case "ListItem": return Reflected564.n0(next)
        case "LivingDotsBackground": return Reflected565.n0(next)
        case "MenuSection": return Reflected566.n0(next)
        case "MenuSections": return Reflected567.n0(next)
        case "MenuSectionErrorRow": return Reflected568.n0(next)
        case "MenuCell": return Reflected569.n0(next)
        case "MenuCellMenuPicker": return Reflected570.n0(next)
        case "MenuCellLeadingItem": return Reflected571.n0(next)
        case "MenuCellLabelColumn": return Reflected572.n0(next)
        case "MenuCellTrailingItems": return Reflected573.n0(next)
        case "MenuCellPointerHoverModifier": return Reflected574.n0(next)
        case "MenuIconDecoration": return Reflected575.n0(next)
        case "MenuCellLeadingImage": return Reflected576.n0(next)
        case "MenuCellLabelRow": return Reflected577.n0(next)
        case "MenuCellWorkerCountLabel": return Reflected578.n0(next)
        case "MenuCellStatusIndicatorView": return Reflected579.n0(next)
        case "MenuCellTrailingMenu": return Reflected580.n0(next)
        case "OutcomeStatusIndicator": return Reflected581.n0(next)
        case "PaddedDivider": return Reflected582.n0(next)
        case "AdaptiveSheetNavigationStack": return Reflected583.n0(next)
        case "AdaptiveSheetPresentation": return Reflected584.n0(next)
        case "AdaptiveSheetRootChrome": return Reflected585.n0(next)
        case "SheetWindowSizeClassReader": return Reflected586.n0(next)
        case "ProjectIdentityIcon": return Reflected587.n0(next)
        case "HoverFadingDivider": return Reflected588.n0(next)
        case "RowDividerHoverTracker": return Reflected589.n0(next)
        case "SafariView": return Reflected590.n0(next)
        case "ScrollNavigationBarFadeAnchorModifier": return Reflected591.n0(next)
        case "ScrollingNavigationBarBackgroundModifier": return Reflected592.n0(next)
        case "SearchCancelButtonHider": return Reflected593.n0(next)
        case "SectionHeader": return Reflected594.n0(next)
        case "ShimmerBandMaskView": return Reflected595.n0(next)
        case "SkeletonBar": return Reflected596.n0(next)
        case "StatusPill": return Reflected597.n0(next)
        case "VerticalOnlySheetPanInstaller": return Reflected598.n0(next)
        case "WorkingDotsView": return Reflected599.n0(next)
        case "WorkingDotsRepresentable": return Reflected600.n0(next)
        case "MermaidDiagramView": return Reflected601.n0(next)
        default: return placeholder(name)
        }
    }
}
