import SwiftUI
import Foundation

struct ComposerControls: View {
    static let defaultMode = "Ask"
    static let defaultModel = "Auto"
    static let defaultRuntime = "Local"

    @Binding var mode: String
    @Binding var model: String
    @Binding var runtime: String

    @State private var activeSheet: CCPComposerSheet?
    @State private var modelQuery = ""
    @State private var runtimeQuery = ""

    init(mode: Binding<String>, model: Binding<String>, runtime: Binding<String>) {
        self._mode = mode
        self._model = model
        self._runtime = runtime
    }

    var body: some View {
        ViewThatFits(in: .horizontal) {
            controlPills
            ScrollView(.horizontal, showsIndicators: false) {
                controlPills
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .onAppear {
            applyInitialValues()
            #if targetEnvironment(simulator) && DEBUG
            switch ProcessInfo.processInfo.environment["RECOVER_CAPTURE"] {
            case "model": present(.model)
            case "runtime": present(.runtime)
            case "usage": present(.usage)
            default: break
            }
            #endif
        }
        .sheet(item: $activeSheet) { destination in
            switch destination {
            case .model:
                CCPModelSheet(selection: $model, query: $modelQuery)
            case .runtime:
                CCPRuntimeSheet(selection: $runtime, query: $runtimeQuery)
            case .usage:
                CCPUsageSheet()
            }
        }
    }

    private var controlPills: some View {
        HStack(spacing: 6) {
            Menu {
                Picker("Mode", selection: $mode) {
                    ForEach(CCPMode.allCases) { option in
                        Label(option.title, systemImage: option.symbol)
                            .tag(option.rawValue)
                    }
                }
            } label: {
                CCPPillLabel(title: displayedMode)
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Mode, \(displayedMode)")
            .accessibilityHint("Choose how the agent responds")
            .accessibilityIdentifier("composer.modePill")

            Button {
                present(.model)
            } label: {
                CCPPillLabel(title: displayedModel)
            }
            .buttonStyle(CCPPillButtonStyle())
            .accessibilityLabel("Model, \(displayedModel)")
            .accessibilityHint("Choose a local model option")
            .accessibilityIdentifier("composer.modelButton")

            Button {
                present(.runtime)
            } label: {
                CCPPillLabel(title: displayedRuntime, systemImage: "desktopcomputer")
            }
            .buttonStyle(CCPPillButtonStyle())
            .accessibilityLabel("Runtime, \(displayedRuntime)")
            .accessibilityHint("Choose a runtime or operating system")
            .accessibilityIdentifier("composer.workerPickerButton")

            Button {
                present(.usage)
            } label: {
                CCPPillLabel(title: "Usage", systemImage: "chart.bar", showsChevron: false)
            }
            .buttonStyle(CCPPillButtonStyle())
            .accessibilityLabel("Usage")
            .accessibilityHint("View plan and usage details")
            .accessibilityIdentifier("composer.usageReadout")
        }
        .fixedSize(horizontal: true, vertical: false)
    }

    private var displayedMode: String {
        mode.isEmpty ? Self.defaultMode : mode
    }

    private var displayedModel: String {
        model.isEmpty ? Self.defaultModel : model
    }

    private var displayedRuntime: String {
        runtime.isEmpty ? Self.defaultRuntime : runtime
    }

    private func applyInitialValues() {
        if mode.isEmpty { mode = Self.defaultMode }
        if model.isEmpty { model = Self.defaultModel }
        if runtime.isEmpty { runtime = Self.defaultRuntime }
    }

    private func present(_ destination: CCPComposerSheet) {
        switch destination {
        case .model:
            modelQuery = ""
        case .runtime:
            runtimeQuery = ""
        case .usage:
            break
        }
        activeSheet = destination
    }
}

private enum CCPComposerSheet: String, Identifiable {
    case model
    case runtime
    case usage

    var id: String { rawValue }
}

private enum CCPMode: String, CaseIterable, Identifiable {
    case ask = "Ask"
    case plan = "Plan"
    case build = "Build"

    var id: String { rawValue }
    var title: String { rawValue }

    var symbol: String {
        switch self {
        case .ask:
            return "text.bubble"
        case .plan:
            return "list.bullet.clipboard"
        case .build:
            return "hammer"
        }
    }
}

private enum CCPRuntimeGroup: Equatable {
    case device
    case operatingSystem
}

private enum CCPRuntimeOption: String, CaseIterable, Identifiable {
    case local = "Local"
    case macos = "macOS"
    case linux = "Linux"
    case windows = "Windows"

    var id: String { rawValue }
    var title: String { rawValue }

    var group: CCPRuntimeGroup {
        switch self {
        case .local:
            return .device
        case .macos, .linux, .windows:
            return .operatingSystem
        }
    }

    var symbol: String {
        switch self {
        case .local:
            return "laptopcomputer"
        case .macos:
            return "desktopcomputer"
        case .linux:
            return "terminal"
        case .windows:
            return "square.grid.2x2"
        }
    }

    var subtitle: String {
        switch self {
        case .local:
            return "Use this device for the local preview"
        case .macos, .linux, .windows:
            return "Operating system preference for local previews"
        }
    }
}

private struct CCPPillLabel: View {
    let title: String
    var systemImage: String?
    var showsChevron = true

    var body: some View {
        HStack(spacing: 4) {
            if let systemImage {
                Image(systemName: systemImage)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(Color("IconSecondary"))
                    .accessibilityHidden(true)
            }
            Text(title)
                .font(.custom("CursorGothic-Regular", size: 14, relativeTo: .subheadline))
                .foregroundStyle(Color("TextPrimary"))
                .lineLimit(1)
            if showsChevron {
                CoreIcon.chevronDown.image(10)
                    .foregroundStyle(Color("IconSecondary"))
            }
        }
        .padding(.horizontal, 9)
        .padding(.vertical, 6)
        .frame(minHeight: 36)
        .background(Color("BgTertiary"), in: Capsule())
        .overlay {
            Capsule()
                .strokeBorder(Color.primary.opacity(0.08), lineWidth: 0.5)
        }
        .contentShape(Capsule())
    }
}

private struct CCPPillButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .opacity(configuration.isPressed ? 0.68 : 1)
    }
}

private struct CCPModelSheet: View {
    @Binding var selection: String
    @Binding var query: String
    @Environment(\.dismiss) private var dismiss

    private var trimmedQuery: String {
        query.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private var showsAuto: Bool {
        trimmedQuery.isEmpty || "Auto".localizedCaseInsensitiveContains(trimmedQuery)
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    if showsAuto {
                        CCPSectionHeader(title: "Available")
                        CCPMenuGroup {
                            Button {
                                selection = "Auto"
                                dismiss()
                            } label: {
                                CCPSelectionRow(
                                    title: "Auto",
                                    subtitle: "Default local selection",
                                    systemImage: "sparkles",
                                    selected: selection == "Auto"
                                )
                            }
                            .buttonStyle(.plain)
                            .accessibilityIdentifier("modelsSheet.activeAutoRow")
                        }
                        CCPInlineNote(
                            systemImage: "info.circle",
                            text: "Only Auto is available in this local preview. No online models are connected."
                        )
                    } else {
                        CCPEmptyState(
                            systemImage: "magnifyingglass",
                            title: "No models match \"\(trimmedQuery)\".",
                            message: "Try \"Auto\", the only model available in this local preview."
                        )
                        .accessibilityIdentifier("modelsSheet.empty")
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
            }
            .searchable(text: $query, prompt: "Models...")
            .navigationTitle("Model")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        dismiss()
                    } label: {
                        CoreIcon.close.image(18)
                    }
                    .accessibilityLabel("Close")
                    .accessibilityIdentifier("modelsSheet.close")
                }
            }
        }
        .presentationDetents([.medium, .large])
        .presentationDragIndicator(.visible)
        .presentationBackground(.regularMaterial)
        .accessibilityIdentifier("modelsSheet.sheet")
    }
}

private struct CCPRuntimeSheet: View {
    @Binding var selection: String
    @Binding var query: String
    @Environment(\.dismiss) private var dismiss

    private var trimmedQuery: String {
        query.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private var matches: [CCPRuntimeOption] {
        guard !trimmedQuery.isEmpty else { return CCPRuntimeOption.allCases }
        return CCPRuntimeOption.allCases.filter {
            $0.title.localizedCaseInsensitiveContains(trimmedQuery)
                || $0.subtitle.localizedCaseInsensitiveContains(trimmedQuery)
        }
    }

    private var deviceMatches: [CCPRuntimeOption] {
        matches.filter { $0.group == .device }
    }

    private var operatingSystemMatches: [CCPRuntimeOption] {
        matches.filter { $0.group == .operatingSystem }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    if matches.isEmpty {
                        CCPEmptyState(
                            systemImage: "magnifyingglass",
                            title: "No Matching Results for \"\(trimmedQuery)\"",
                            message: "Try \"Local\", \"macOS\", \"Linux\", or \"Windows\"."
                        )
                        .accessibilityIdentifier("workerPicker.empty")
                    } else {
                        if !deviceMatches.isEmpty {
                            runtimeSection(title: "This Device", options: deviceMatches)
                        }
                        if !operatingSystemMatches.isEmpty {
                            runtimeSection(title: "Operating System", options: operatingSystemMatches)
                        }
                        CCPInlineNote(
                            systemImage: "info.circle",
                            text: "Runtime and operating system choices only update this local preview. No remote machine is contacted."
                        )
                        .accessibilityIdentifier("osPicker.note")
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
            }
            .searchable(text: $query, prompt: "Runtimes...")
            .navigationTitle("Runtime")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        dismiss()
                    } label: {
                        CoreIcon.close.image(18)
                    }
                    .accessibilityLabel("Close")
                    .accessibilityIdentifier("workerPicker.close")
                }
            }
        }
        .presentationDetents([.medium, .large])
        .presentationDragIndicator(.visible)
        .presentationBackground(.regularMaterial)
        .accessibilityIdentifier("workerPicker.sheet")
    }

    private func runtimeSection(title: String, options: [CCPRuntimeOption]) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            CCPSectionHeader(title: title)
            CCPMenuGroup {
                ForEach(options.indices, id: \.self) { index in
                    if index > 0 {
                        CCPRowDivider()
                    }
                    let option = options[index]
                    Button {
                        selection = option.rawValue
                        dismiss()
                    } label: {
                        CCPSelectionRow(
                            title: option.title,
                            subtitle: option.subtitle,
                            systemImage: option.symbol,
                            selected: selection == option.rawValue
                        )
                    }
                    .buttonStyle(.plain)
                    .accessibilityIdentifier("runtime.option.\(option.rawValue)")
                }
            }
        }
    }
}

private struct CCPUsageSheet: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    unavailableNotice
                    usageSection(title: "My plan") {
                        CCPInfoRow(
                            systemImage: "person.crop.circle",
                            title: "Current plan",
                            value: "Local preview",
                            identifier: "usage.currentPlan"
                        )
                    }
                    usageSection(title: "Usage limits") {
                        CCPIncludedUsageRow()
                    }
                    usageSection(title: "Additional usage") {
                        CCPInfoRow(
                            systemImage: "creditcard",
                            title: "On-demand usage",
                            value: "Not connected",
                            identifier: "usage.onDemand"
                        )
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
            }
            .navigationTitle("Usage")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        dismiss()
                    } label: {
                        CoreIcon.close.image(18)
                    }
                    .accessibilityLabel("Close")
                    .accessibilityIdentifier("planUsage.close")
                }
            }
        }
        .presentationDetents([.medium, .large])
        .presentationDragIndicator(.visible)
        .presentationBackground(.regularMaterial)
        .accessibilityIdentifier("planUsage.sheet")
    }

    private var unavailableNotice: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: "exclamationmark.triangle.fill")
                .font(.headline)
                .foregroundStyle(Color("IconYellow"))
                .frame(width: 32, height: 32)
                .background(Color("BgTertiary"), in: RoundedRectangle(cornerRadius: 10, style: .continuous))
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 4) {
                Text("Couldn't load your usage.")
                    .font(.custom("CursorGothic-Bold", size: 16, relativeTo: .headline))
                    .foregroundStyle(Color("TextPrimary"))
                    .fixedSize(horizontal: false, vertical: true)
                Text("Plan and usage details require a connected account. Nothing is loaded in this local preview.")
                    .font(.custom("CursorGothic-Regular", size: 13, relativeTo: .footnote))
                    .foregroundStyle(Color("TextSecondary"))
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color("BgElevated"), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .strokeBorder(Color.primary.opacity(0.08), lineWidth: 0.5)
        }
        .accessibilityElement(children: .combine)
        .accessibilityIdentifier("planUsage.unavailable")
    }

    private func usageSection<Content: View>(
        title: String,
        @ViewBuilder content: () -> Content
    ) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            CCPSectionHeader(title: title)
            CCPMenuGroup(content: content)
        }
    }
}

private struct CCPSectionHeader: View {
    let title: String

    var body: some View {
        Text(title)
            .font(.custom("CursorGothic-Bold", size: 13, relativeTo: .footnote))
            .foregroundStyle(Color("TextSecondary"))
            .padding(.horizontal, 4)
    }
}

private struct CCPMenuGroup<Content: View>: View {
    private let content: Content

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        VStack(spacing: 0) {
            content
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color("BgElevated"), in: RoundedRectangle(cornerRadius: 16, style: .continuous))
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .strokeBorder(Color.primary.opacity(0.08), lineWidth: 0.5)
        }
    }
}

private struct CCPRowDivider: View {
    var body: some View {
        Rectangle()
            .fill(Color("BgTertiary"))
            .frame(height: 0.5)
            .padding(.leading, 58)
            .accessibilityHidden(true)
    }
}

private struct CCPSelectionRow: View {
    let title: String
    let subtitle: String
    let systemImage: String
    let selected: Bool

    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    var body: some View {
        HStack(alignment: dynamicTypeSize.isAccessibilitySize ? .top : .center, spacing: 12) {
            Image(systemName: systemImage)
                .font(.system(size: 15, weight: .semibold))
                .foregroundStyle(selected ? Color("IconPrimary") : Color("IconSecondary"))
                .frame(width: 32, height: 32)
                .background(
                    selected ? Color("BgChrome") : Color("BgTertiary"),
                    in: RoundedRectangle(cornerRadius: 10, style: .continuous)
                )
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.custom("CursorGothic-Regular", size: 16, relativeTo: .body))
                    .foregroundStyle(Color("TextPrimary"))
                    .fixedSize(horizontal: false, vertical: true)
                if !subtitle.isEmpty {
                    Text(subtitle)
                        .font(.custom("CursorGothic-Regular", size: 13, relativeTo: .footnote))
                        .foregroundStyle(Color("TextSecondary"))
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            .multilineTextAlignment(.leading)
            Spacer(minLength: 8)
            if selected {
                CoreIcon.check.image(15)
                    .foregroundStyle(Color("IconPrimary"))
                    .padding(.top, dynamicTypeSize.isAccessibilitySize ? 6 : 0)
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(selected ? Color("BgTertiary").opacity(0.55) : Color.clear)
        .contentShape(Rectangle())
    }
}

private struct CCPInfoRow: View {
    let systemImage: String
    let title: String
    let value: String
    let identifier: String

    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    var body: some View {
        Group {
            if dynamicTypeSize.isAccessibilitySize {
                VStack(alignment: .leading, spacing: 8) {
                    titleView
                    valueView(alignment: .leading)
                }
            } else {
                HStack(spacing: 12) {
                    titleView
                    Spacer(minLength: 12)
                    valueView(alignment: .trailing)
                }
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .accessibilityElement(children: .combine)
        .accessibilityIdentifier(identifier)
    }

    private var titleView: some View {
        HStack(spacing: 12) {
            Image(systemName: systemImage)
                .font(.system(size: 15, weight: .semibold))
                .foregroundStyle(Color("IconSecondary"))
                .frame(width: 32, height: 32)
                .background(Color("BgTertiary"), in: RoundedRectangle(cornerRadius: 10, style: .continuous))
                .accessibilityHidden(true)
            Text(title)
                .font(.custom("CursorGothic-Regular", size: 16, relativeTo: .body))
                .foregroundStyle(Color("TextPrimary"))
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    private func valueView(alignment: TextAlignment) -> some View {
        Text(value)
            .font(.custom("CursorGothic-Regular", size: 14, relativeTo: .subheadline))
            .foregroundStyle(Color("TextSecondary"))
            .multilineTextAlignment(alignment)
            .fixedSize(horizontal: false, vertical: true)
    }
}

private struct CCPIncludedUsageRow: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            ViewThatFits(in: .horizontal) {
                HStack(spacing: 12) {
                    titleView
                    Spacer(minLength: 12)
                    statusView
                }
                VStack(alignment: .leading, spacing: 8) {
                    titleView
                    statusView
                }
            }
            Capsule()
                .fill(Color("BgTertiary"))
                .frame(height: 6)
                .accessibilityHidden(true)
            Text("Usage data isn't available in this local preview.")
                .font(.custom("CursorGothic-Regular", size: 13, relativeTo: .footnote))
                .foregroundStyle(Color("TextSecondary"))
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .accessibilityElement(children: .combine)
        .accessibilityIdentifier("usage.included")
    }

    private var titleView: some View {
        HStack(spacing: 12) {
            Image(systemName: "gauge.with.dots.needle.33percent")
                .font(.system(size: 15, weight: .semibold))
                .foregroundStyle(Color("IconSecondary"))
                .frame(width: 32, height: 32)
                .background(Color("BgTertiary"), in: RoundedRectangle(cornerRadius: 10, style: .continuous))
                .accessibilityHidden(true)
            Text("Included usage")
                .font(.custom("CursorGothic-Regular", size: 16, relativeTo: .body))
                .foregroundStyle(Color("TextPrimary"))
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    private var statusView: some View {
        Text("Unavailable")
            .font(.custom("CursorGothic-Regular", size: 14, relativeTo: .subheadline))
            .foregroundStyle(Color("TextSecondary"))
    }
}

private struct CCPInlineNote: View {
    let systemImage: String
    let text: String

    var body: some View {
        HStack(alignment: .top, spacing: 8) {
            Image(systemName: systemImage)
                .font(.footnote.weight(.semibold))
                .foregroundStyle(Color("IconTertiary"))
                .accessibilityHidden(true)
            Text(text)
                .font(.custom("CursorGothic-Regular", size: 13, relativeTo: .footnote))
                .foregroundStyle(Color("TextSecondary"))
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(.horizontal, 4)
        .accessibilityElement(children: .combine)
    }
}

private struct CCPEmptyState: View {
    let systemImage: String
    let title: String
    let message: String

    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: systemImage)
                .font(.system(size: 24, weight: .semibold))
                .foregroundStyle(Color("IconTertiary"))
                .frame(width: 56, height: 56)
                .background(Color("BgElevated"), in: Circle())
                .overlay {
                    Circle()
                        .strokeBorder(Color.primary.opacity(0.08), lineWidth: 0.5)
                }
                .accessibilityHidden(true)
            Text(title)
                .font(.custom("CursorGothic-Bold", size: 16, relativeTo: .headline))
                .foregroundStyle(Color("TextPrimary"))
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
            Text(message)
                .font(.custom("CursorGothic-Regular", size: 13, relativeTo: .footnote))
                .foregroundStyle(Color("TextSecondary"))
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 32)
        .frame(maxWidth: .infinity)
        .accessibilityElement(children: .combine)
    }
}
