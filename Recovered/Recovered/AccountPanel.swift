import SwiftUI
import UIKit
import Foundation

struct AccountPanel: View {
    @AppStorage("core.appearance") private var appearance = "system"
    @AppStorage("accountPanel.preferences.haptics") private var hapticFeedback = true
    @AppStorage("accountPanel.preferences.sounds") private var soundEffects = true
    @AppStorage("accountPanel.preferences.autoScroll") private var autoScrollResponses = true
    @AppStorage("accountPanel.privacy.analytics") private var usageAnalytics = false
    @AppStorage("accountPanel.privacy.crashReports") private var crashReports = false

    @State private var showAppIconPicker = false
    @State private var currentIconName = AccountPanelAppIconOption.primaryName
    @State private var showSignOutNotice = false
    @State private var showDeleteAccountNotice = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 26) {
                profileHero
                appearanceSection
                preferencesSection
                privacySection
                planSection
                accountSection
                moreSection
                versionFooter
            }
            .padding(.horizontal, 18)
            .padding(.top, 12)
            .padding(.bottom, 30)
        }
        .scrollIndicators(.hidden)
        .background(Color("BgChrome").ignoresSafeArea())
        .navigationTitle("Profile")
        .navigationBarTitleDisplayMode(.inline)
        .accessibilityIdentifier("accountPanel.root")
        .onAppear {
            normalizeAppearance()
            syncCurrentIcon()
        }
        .sheet(isPresented: $showAppIconPicker, onDismiss: {
            syncCurrentIcon()
        }) {
            NavigationStack {
                AccountPanelAppIconPicker()
            }
        }
        .alert("Sign Out Unavailable", isPresented: $showSignOutNotice) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("No account is connected. This local preview is not signed in to any service.")
        }
        .alert("No Account to Delete", isPresented: $showDeleteAccountNotice) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("There is no remote account or local account record associated with this preview.")
        }
    }

    private var profileHero: some View {
        HStack(alignment: .center, spacing: 14) {
            ZStack {
                Circle()
                    .fill(Color("BgTertiary"))
                CoreIcon.account.image(30)
            }
            .frame(width: 64, height: 64)
            .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: 4) {
                Text("Local Preview")
                    .font(.title3.weight(.semibold))
                    .fixedSize(horizontal: false, vertical: true)
                Text("Not signed in")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                Label("Settings stay on this device", systemImage: "iphone")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            Spacer(minLength: 0)
        }
        .padding(16)
        .background(cardBackground)
    }

    private var appearanceSection: some View {
        panelSection(title: "Appearance") {
            VStack(alignment: .leading, spacing: 12) {
                Picker("Appearance", selection: appearanceBinding) {
                    ForEach(AccountPanelAppearance.allCases) { option in
                        Text(option.title).tag(option.rawValue)
                    }
                }
                .pickerStyle(.segmented)
                .accessibilityIdentifier("accountPanel.appearance.picker")

                Text(selectedAppearance.explanation)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(14)
        }
    }

    private var preferencesSection: some View {
        panelSection(title: "Preferences") {
            VStack(spacing: 0) {
                AccountPanelToggleRow(
                    systemImage: "hand.tap",
                    title: "Haptic Feedback",
                    subtitle: "Use subtle touch feedback for controls.",
                    isOn: $hapticFeedback
                )
                .accessibilityIdentifier("accountPanel.preferences.haptics")

                AccountPanelRowDivider()

                AccountPanelToggleRow(
                    systemImage: "speaker.wave.2.fill",
                    title: "Sound Effects",
                    subtitle: "Play sounds for local interactions.",
                    isOn: $soundEffects
                )
                .accessibilityIdentifier("accountPanel.preferences.sounds")

                AccountPanelRowDivider()

                AccountPanelToggleRow(
                    systemImage: "arrow.down.circle",
                    title: "Auto-Scroll Responses",
                    subtitle: "Keep newly added content in view.",
                    isOn: $autoScrollResponses
                )
                .accessibilityIdentifier("accountPanel.preferences.autoScroll")
            }
        }
    }

    private var privacySection: some View {
        panelSection(title: "Privacy") {
            VStack(spacing: 0) {
                AccountPanelToggleRow(
                    systemImage: "chart.bar.fill",
                    title: "Usage Analytics",
                    subtitle: "Remember this choice locally. Nothing is transmitted.",
                    isOn: $usageAnalytics
                )
                .accessibilityIdentifier("accountPanel.privacy.analytics")

                AccountPanelRowDivider()

                AccountPanelToggleRow(
                    systemImage: "exclamationmark.triangle",
                    title: "Crash Reports",
                    subtitle: "Remember this choice locally. No reports are sent.",
                    isOn: $crashReports
                )
                .accessibilityIdentifier("accountPanel.privacy.crashReports")

                AccountPanelRowDivider()

                NavigationLink {
                    AccountPanelPrivacyView()
                } label: {
                    AccountPanelNavigationRow(
                        systemImage: "lock.shield",
                        title: "Data & Privacy",
                        subtitle: "How local preview data is handled"
                    )
                }
                .buttonStyle(.plain)
                .accessibilityIdentifier("accountPanel.privacy.details")
            }
        }
    }

    private var planSection: some View {
        panelSection(title: "Plan") {
            NavigationLink {
                AccountPanelUsageView()
            } label: {
                AccountPanelNavigationRow(
                    systemImage: "chart.bar.xaxis",
                    title: "Plan usage",
                    subtitle: "Included and on-demand usage"
                )
            }
            .buttonStyle(.plain)
            .accessibilityIdentifier("accountPanel.usage.link")
        }
    }

    private var accountSection: some View {
        panelSection(title: "Account") {
            VStack(spacing: 0) {
                AccountPanelNavigationRow(
                    systemImage: "person.crop.circle",
                    title: "Local Preview",
                    subtitle: "No account is connected",
                    showsChevron: false
                )

                AccountPanelRowDivider()

                Button {
                    showSignOutNotice = true
                } label: {
                    AccountPanelActionRow(
                        systemImage: "rectangle.portrait.and.arrow.right",
                        title: "Sign out"
                    )
                }
                .buttonStyle(.plain)
                .accessibilityIdentifier("accountPanel.signOut")

                AccountPanelRowDivider()

                Button {
                    showDeleteAccountNotice = true
                } label: {
                    AccountPanelActionRow(
                        systemImage: "trash",
                        title: "Delete Account",
                        tint: .red,
                        iconTint: .red
                    )
                }
                .buttonStyle(.plain)
                .accessibilityIdentifier("accountPanel.deleteAccount")
            }
        }
    }

    private var moreSection: some View {
        panelSection(title: "More") {
            VStack(spacing: 0) {
                Button {
                    showAppIconPicker = true
                } label: {
                    AccountPanelAppIconRow(option: AccountPanelAppIconOption.option(for: currentIconName))
                }
                .buttonStyle(.plain)
                .accessibilityIdentifier("accountPanel.appIcon")

                AccountPanelRowDivider()

                NavigationLink {
                    AccountPanelAcknowledgementsView()
                } label: {
                    AccountPanelNavigationRow(
                        systemImage: "checkmark.seal",
                        title: "Acknowledgements",
                        subtitle: "Open-source licenses"
                    )
                }
                .buttonStyle(.plain)
                .accessibilityIdentifier("accountPanel.acknowledgements")
            }
        }
    }

    private var versionFooter: some View {
        let version = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String
        let build = Bundle.main.object(forInfoDictionaryKey: "CFBundleVersion") as? String
        let value: String
        if let version, let build {
            value = "App version \(version) (\(build))"
        } else if let version {
            value = "App version \(version)"
        } else {
            value = "Local preview build"
        }

        return Text(value)
            .font(.caption)
            .foregroundStyle(.tertiary)
            .frame(maxWidth: .infinity)
            .multilineTextAlignment(.center)
            .padding(.top, 2)
    }

    private var cardBackground: some View {
        RoundedRectangle(cornerRadius: 22, style: .continuous)
            .fill(Color("BgElevated"))
            .overlay {
                RoundedRectangle(cornerRadius: 22, style: .continuous)
                    .strokeBorder(.quaternary, lineWidth: 0.5)
            }
    }

    private var selectedAppearance: AccountPanelAppearance {
        AccountPanelAppearance(rawValue: appearance) ?? .system
    }

    private var appearanceBinding: Binding<String> {
        Binding(
            get: { selectedAppearance.rawValue },
            set: { appearance = AccountPanelAppearance(rawValue: $0)?.rawValue ?? AccountPanelAppearance.system.rawValue }
        )
    }

    private func panelSection<Content: View>(
        title: String,
        @ViewBuilder content: () -> Content
    ) -> some View {
        VStack(alignment: .leading, spacing: 9) {
            Text(title)
                .font(.footnote.weight(.semibold))
                .foregroundStyle(.secondary)
                .padding(.horizontal, 4)

            AccountPanelCard {
                content()
            }
        }
    }

    private func normalizeAppearance() {
        guard AccountPanelAppearance(rawValue: appearance) != nil else {
            appearance = AccountPanelAppearance.system.rawValue
            return
        }
    }

    @MainActor
    private func syncCurrentIcon() {
        currentIconName = UIApplication.shared.alternateIconName ?? AccountPanelAppIconOption.primaryName
    }
}

private enum AccountPanelAppearance: String, CaseIterable, Identifiable {
    case system = "system"
    case light = "light"
    case dark = "dark"

    var id: String { rawValue }

    var title: String {
        switch self {
        case .system: return "System"
        case .light: return "Light"
        case .dark: return "Dark"
        }
    }

    var explanation: String {
        switch self {
        case .system: return "Match the device appearance."
        case .light: return "Use the light appearance throughout the app."
        case .dark: return "Use the dark appearance throughout the app."
        }
    }
}

private struct AccountPanelCard<Content: View>: View {
    private let content: Content

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        content
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color("BgElevated"), in: RoundedRectangle(cornerRadius: 20, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .strokeBorder(.quaternary, lineWidth: 0.5)
            }
    }
}

private struct AccountPanelRowDivider: View {
    var body: some View {
        Divider()
            .padding(.leading, 58)
    }
}

private struct AccountPanelIconTile: View {
    let systemImage: String
    var tint: Color = .secondary

    var body: some View {
        Image(systemName: systemImage)
            .font(.body.weight(.semibold))
            .foregroundStyle(tint)
            .frame(width: 32, height: 32)
            .background(Color("BgTertiary"), in: RoundedRectangle(cornerRadius: 9, style: .continuous))
            .accessibilityHidden(true)
    }
}

private struct AccountPanelRowText: View {
    let title: String
    var subtitle: String? = nil
    var tint: Color = .primary

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(title)
                .font(.body)
                .foregroundStyle(tint)
                .fixedSize(horizontal: false, vertical: true)
            if let subtitle {
                Text(subtitle)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .multilineTextAlignment(.leading)
    }
}

private struct AccountPanelToggleRow: View {
    let systemImage: String
    let title: String
    let subtitle: String
    @Binding var isOn: Bool

    var body: some View {
        Toggle(isOn: $isOn) {
            HStack(alignment: .center, spacing: 12) {
                AccountPanelIconTile(systemImage: systemImage)
                AccountPanelRowText(title: title, subtitle: subtitle)
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 11)
    }
}

private struct AccountPanelNavigationRow: View {
    let systemImage: String
    let title: String
    let subtitle: String
    var showsChevron = true

    var body: some View {
        HStack(alignment: .center, spacing: 12) {
            AccountPanelIconTile(systemImage: systemImage)
            AccountPanelRowText(title: title, subtitle: subtitle)
            Spacer(minLength: 8)
            if showsChevron {
                Image(systemName: "chevron.right")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.tertiary)
                    .accessibilityHidden(true)
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .contentShape(Rectangle())
    }
}

private struct AccountPanelActionRow: View {
    let systemImage: String
    let title: String
    var tint: Color = .primary
    var iconTint: Color = .secondary

    var body: some View {
        HStack(alignment: .center, spacing: 12) {
            AccountPanelIconTile(systemImage: systemImage, tint: iconTint)
            AccountPanelRowText(title: title, tint: tint)
            Spacer(minLength: 0)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .contentShape(Rectangle())
    }
}

private struct AccountPanelAppIconRow: View {
    let option: AccountPanelAppIconOption

    var body: some View {
        HStack(alignment: .center, spacing: 12) {
            AccountPanelIconTile(systemImage: "app.badge")
            AccountPanelRowText(title: "App Icon", subtitle: option.title)
            Spacer(minLength: 8)
            AccountPanelAppIconImage(name: option.preview)
                .frame(width: 34, height: 34)
                .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                .overlay {
                    RoundedRectangle(cornerRadius: 8, style: .continuous)
                        .strokeBorder(.quaternary, lineWidth: 0.5)
                }
                .accessibilityHidden(true)
            Image(systemName: "chevron.right")
                .font(.caption.weight(.semibold))
                .foregroundStyle(.tertiary)
                .accessibilityHidden(true)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 11)
        .contentShape(Rectangle())
    }
}

private struct AccountPanelAppIconOption: Identifiable, Hashable {
    let name: String
    let preview: String
    let title: String

    var id: String { name }

    static let primaryName = "AppIcon-Light"
    static let options: [AccountPanelAppIconOption] = [
        AccountPanelAppIconOption(
            name: "AppIcon-Testflight",
            preview: "AppIcon-Testflight-iOS-Default-1024x1024",
            title: "TestFlight"
        ),
        AccountPanelAppIconOption(
            name: "AppIcon-Dark",
            preview: "AppIcon-Dark-iOS-Default-1024x1024",
            title: "Dark"
        ),
        AccountPanelAppIconOption(
            name: "AppIcon-Light",
            preview: "AppIcon-Light-iOS-Default-1024x1024",
            title: "Light"
        )
    ]

    static func option(for name: String) -> AccountPanelAppIconOption {
        options.first(where: { $0.name == name }) ?? options[options.count - 1]
    }
}

private struct AccountPanelAppIconImage: View {
    let name: String

    var body: some View {
        if let image = UIImage(named: name) {
            Image(uiImage: image)
                .resizable()
                .scaledToFit()
        } else {
            ZStack {
                LinearGradient(
                    colors: [Color("BgTertiary"), Color("BgNeutral")],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                Image(systemName: "app.fill")
                    .font(.title3)
                    .foregroundStyle(.secondary)
            }
        }
    }
}

private struct AccountPanelAppIconPicker: View {
    @Environment(\.dismiss) private var dismiss

    @State private var currentName = AccountPanelAppIconOption.primaryName
    @State private var selectedName = AccountPanelAppIconOption.primaryName
    @State private var isApplying = false
    @State private var showError = false
    @State private var errorMessage = ""

    private let columns = [
        GridItem(.adaptive(minimum: 92), spacing: 16)
    ]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text("Choose an icon for this device.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)

                LazyVGrid(columns: columns, spacing: 18) {
                    ForEach(AccountPanelAppIconOption.options) { option in
                        iconTile(option)
                    }
                }

                Text("Changing the icon only affects this installation. If alternate icons are unavailable, no change is made.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)

                Button {
                    applySelection()
                } label: {
                    HStack(spacing: 8) {
                        if isApplying {
                            ProgressView()
                                .tint(Color(uiColor: .systemBackground))
                        }
                        Text(isApplying ? "Applying..." : "Apply Icon")
                            .font(.headline)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(Color.primary, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
                    .foregroundStyle(Color(uiColor: .systemBackground))
                }
                .buttonStyle(.plain)
                .disabled(isApplying || selectedName == currentName)
                .opacity(isApplying || selectedName == currentName ? 0.45 : 1)
                .accessibilityIdentifier("accountPanel.appIcon.apply")
            }
            .padding(20)
        }
        .background(Color("BgElevated").ignoresSafeArea())
        .navigationTitle("App Icon")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("Cancel") {
                    dismiss()
                }
                .disabled(isApplying)
                .accessibilityIdentifier("accountPanel.appIcon.cancel")
            }
        }
        .onAppear {
            syncCurrentIcon()
        }
        .interactiveDismissDisabled(isApplying)
        .alert("App Icon Not Changed", isPresented: $showError) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(errorMessage)
        }
    }

    private func iconTile(_ option: AccountPanelAppIconOption) -> some View {
        let isSelected = selectedName == option.name

        return Button {
            selectedName = option.name
        } label: {
            VStack(spacing: 9) {
                ZStack(alignment: .topTrailing) {
                    AccountPanelAppIconImage(name: option.preview)
                        .frame(width: 82, height: 82)
                        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                        .padding(5)
                        .overlay {
                            RoundedRectangle(cornerRadius: 23, style: .continuous)
                                .strokeBorder(
                                    isSelected ? Color.primary : Color.clear,
                                    lineWidth: 2
                                )
                        }

                    if isSelected {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.title3)
                            .symbolRenderingMode(.palette)
                            .foregroundStyle(Color(uiColor: .systemBackground), Color.primary)
                            .padding(1)
                    }
                }

                Text(option.title)
                    .font(.subheadline.weight(isSelected ? .semibold : .regular))
                    .foregroundStyle(.primary)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(option.title)
        .accessibilityValue(isSelected ? "Selected" : "Not selected")
        .accessibilityAddTraits(isSelected ? .isSelected : [])
        .accessibilityIdentifier("accountPanel.appIcon.\(option.title.lowercased())")
    }

    @MainActor
    private func syncCurrentIcon() {
        let active = UIApplication.shared.alternateIconName ?? AccountPanelAppIconOption.primaryName
        currentName = active
        selectedName = active
    }

    @MainActor
    private func applySelection() {
        guard !isApplying else { return }

        let application = UIApplication.shared
        let targetName: String? = selectedName == AccountPanelAppIconOption.primaryName ? nil : selectedName

        guard targetName != application.alternateIconName else {
            dismiss()
            return
        }

        guard application.supportsAlternateIcons else {
            selectedName = currentName
            fail("Alternate app icons are not enabled in this build. No change was made.")
            return
        }

        isApplying = true
        application.setAlternateIconName(targetName) { error in
            Task { @MainActor in
                isApplying = false
                if let error {
                    selectedName = UIApplication.shared.alternateIconName ?? AccountPanelAppIconOption.primaryName
                    fail(error.localizedDescription)
                } else {
                    currentName = selectedName
                    dismiss()
                }
            }
        }
    }

    @MainActor
    private func fail(_ message: String) {
        errorMessage = message
        showError = true
    }
}

private struct AccountPanelUsageView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 22) {
                summaryCard

                section(title: "Current plan") {
                    AccountPanelValueRow(title: "Current plan", value: "Local preview")
                }

                section(title: "Usage limits") {
                    VStack(spacing: 0) {
                        AccountPanelValueRow(
                            title: "Included usage",
                            value: "Unavailable",
                            detail: "Connect an account to view included limits."
                        )
                        AccountPanelRowDivider()
                        AccountPanelValueRow(
                            title: "On-demand usage",
                            value: "Unavailable",
                            detail: "No on-demand usage is tracked locally."
                        )
                    }
                }

                AccountPanelNoticeCard(
                    systemImage: "wifi.slash",
                    title: "Couldn't load your usage.",
                    message: "No account service is connected in this offline build. Usage is not estimated or fabricated."
                )

                Text("When an account service is available, included and on-demand usage will appear here.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(.horizontal, 4)
            }
            .padding(18)
        }
        .scrollIndicators(.hidden)
        .background(Color("BgChrome").ignoresSafeArea())
        .navigationTitle("Usage")
        .navigationBarTitleDisplayMode(.inline)
        .accessibilityIdentifier("accountPanel.usage")
    }

    private var summaryCard: some View {
        HStack(alignment: .center, spacing: 14) {
            AccountPanelIconTile(systemImage: "chart.bar.xaxis")
                .scaleEffect(1.25)
                .frame(width: 44, height: 44)
                .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: 3) {
                Text("Usage limits")
                    .font(.headline)
                    .fixedSize(horizontal: false, vertical: true)
                Text("No account is connected")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            Spacer(minLength: 0)
        }
        .padding(16)
        .background(Color("BgElevated"), in: RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .strokeBorder(.quaternary, lineWidth: 0.5)
        }
    }

    private func section<Content: View>(
        title: String,
        @ViewBuilder content: () -> Content
    ) -> some View {
        VStack(alignment: .leading, spacing: 9) {
            Text(title)
                .font(.footnote.weight(.semibold))
                .foregroundStyle(.secondary)
                .padding(.horizontal, 4)
            AccountPanelCard {
                content()
            }
        }
    }
}

private struct AccountPanelValueRow: View {
    let title: String
    let value: String
    var detail: String? = nil

    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            HStack(alignment: .firstTextBaseline, spacing: 12) {
                Text(title)
                    .font(.body)
                    .fixedSize(horizontal: false, vertical: true)
                Spacer(minLength: 8)
                Text(value)
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.trailing)
                    .fixedSize(horizontal: false, vertical: true)
            }
            if let detail {
                Text(detail)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
    }
}

private struct AccountPanelNoticeCard: View {
    let systemImage: String
    let title: String
    let message: String

    var body: some View {
        VStack(spacing: 10) {
            Image(systemName: systemImage)
                .font(.title2.weight(.semibold))
                .foregroundStyle(.secondary)
                .accessibilityHidden(true)
            Text(title)
                .font(.headline)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
            Text(message)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity)
        .padding(20)
        .background(Color("BgElevated"), in: RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .strokeBorder(.quaternary, lineWidth: 0.5)
        }
    }
}

private struct AccountPanelPrivacyView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                HStack(alignment: .center, spacing: 14) {
                    AccountPanelIconTile(systemImage: "lock.shield")
                        .scaleEffect(1.25)
                        .frame(width: 44, height: 44)
                        .accessibilityHidden(true)
                    VStack(alignment: .leading, spacing: 3) {
                        Text("Local preview only")
                            .font(.headline)
                        Text("Nothing here leaves this device")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    Spacer(minLength: 0)
                }
                .padding(16)
                .background(Color("BgElevated"), in: RoundedRectangle(cornerRadius: 20, style: .continuous))
                .overlay {
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .strokeBorder(.quaternary, lineWidth: 0.5)
                }

                AccountPanelInfoCard(
                    systemImage: "internaldrive",
                    title: "On-device preferences",
                    message: "Appearance and preference choices are saved in UserDefaults on this device."
                )

                AccountPanelInfoCard(
                    systemImage: "person.crop.circle",
                    title: "No account data",
                    message: "There is no signed-in user, profile record, or synced history in this recovered build."
                )

                AccountPanelInfoCard(
                    systemImage: "wifi.slash",
                    title: "No data transmission",
                    message: "This preview has no network integration. Privacy toggles only store your choice and do not send analytics or crash data."
                )
            }
            .padding(18)
        }
        .scrollIndicators(.hidden)
        .background(Color("BgChrome").ignoresSafeArea())
        .navigationTitle("Privacy")
        .navigationBarTitleDisplayMode(.inline)
        .accessibilityIdentifier("accountPanel.privacy")
    }
}

private struct AccountPanelInfoCard: View {
    let systemImage: String
    let title: String
    let message: String

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            AccountPanelIconTile(systemImage: systemImage)
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)
                    .fixedSize(horizontal: false, vertical: true)
                Text(message)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            Spacer(minLength: 0)
        }
        .padding(16)
        .background(Color("BgElevated"), in: RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .strokeBorder(.quaternary, lineWidth: 0.5)
        }
    }
}

private struct AccountPanelAcknowledgement: Decodable, Identifiable {
    let name: String
    let version: String
    let url: String
    let license: String
    let licenseText: String

    var id: String { name }
}

private enum AccountPanelAcknowledgementStore {
    static let libraries: [AccountPanelAcknowledgement] = {
        guard let file = Bundle.main.url(forResource: "acknowledgements", withExtension: "json"),
              let data = try? Data(contentsOf: file) else {
            return []
        }

        struct Document: Decodable {
            let libraries: [AccountPanelAcknowledgement]
        }

        return (try? JSONDecoder().decode(Document.self, from: data))?.libraries ?? []
    }()
}

private struct AccountPanelAcknowledgementsView: View {
    private let libraries = AccountPanelAcknowledgementStore.libraries

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                Text("Grok Build is built on open source. Thanks to the projects below for making it possible. Tap any one to read its license.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(.horizontal, 4)

                if libraries.isEmpty {
                    AccountPanelNoticeCard(
                        systemImage: "doc.text",
                        title: "Acknowledgements Unavailable",
                        message: "The bundled acknowledgements file could not be loaded."
                    )
                } else {
                    AccountPanelCard {
                        VStack(spacing: 0) {
                            ForEach(libraries) { library in
                                NavigationLink {
                                    AccountPanelAcknowledgementDetailView(library: library)
                                } label: {
                                    AccountPanelAcknowledgementRow(library: library)
                                }
                                .buttonStyle(.plain)

                                if library.id != libraries.last?.id {
                                    AccountPanelRowDivider()
                                }
                            }
                        }
                    }
                }
            }
            .padding(18)
        }
        .scrollIndicators(.hidden)
        .background(Color("BgChrome").ignoresSafeArea())
        .navigationTitle("Acknowledgements")
        .navigationBarTitleDisplayMode(.inline)
        .accessibilityIdentifier("accountPanel.acknowledgementsView")
    }
}

private struct AccountPanelAcknowledgementRow: View {
    let library: AccountPanelAcknowledgement

    var body: some View {
        HStack(alignment: .center, spacing: 12) {
            VStack(alignment: .leading, spacing: 3) {
                Text(library.name)
                    .font(.body)
                    .foregroundStyle(.primary)
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)
                Text("Version \(library.version) · \(library.license)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            Spacer(minLength: 8)
            Image(systemName: "chevron.right")
                .font(.caption.weight(.semibold))
                .foregroundStyle(.tertiary)
                .accessibilityHidden(true)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .contentShape(Rectangle())
    }
}

private struct AccountPanelAcknowledgementDetailView: View {
    let library: AccountPanelAcknowledgement

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                VStack(alignment: .leading, spacing: 7) {
                    Text(library.name)
                        .font(.title2.weight(.semibold))
                        .fixedSize(horizontal: false, vertical: true)
                    Text("Version \(library.version) · \(library.license)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding(.horizontal, 4)

                if !library.url.isEmpty {
                    AccountPanelCard {
                        VStack(alignment: .leading, spacing: 5) {
                            Text("Project")
                                .font(.caption.weight(.semibold))
                                .foregroundStyle(.secondary)
                            Text(library.url)
                                .font(.body)
                                .textSelection(.enabled)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                        .padding(14)
                    }
                }

                AccountPanelCard {
                    VStack(alignment: .leading, spacing: 12) {
                        Text(library.license)
                            .font(.headline)
                            .fixedSize(horizontal: false, vertical: true)
                        Text(library.licenseText)
                            .font(.callout)
                            .textSelection(.enabled)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .padding(16)
                }
            }
            .padding(18)
        }
        .scrollIndicators(.hidden)
        .background(Color("BgChrome").ignoresSafeArea())
        .navigationTitle(library.name)
        .navigationBarTitleDisplayMode(.inline)
        .accessibilityIdentifier("accountPanel.acknowledgementDetail")
    }
}
