import SwiftUI
import Foundation
import Security

@MainActor
final class APIConfiguration: ObservableObject {
    static let shared = APIConfiguration()
    @Published var baseURL: String { didSet { UserDefaults.standard.set(baseURL, forKey: "custom.api.baseURL") } }
    @Published var model: String { didSet { UserDefaults.standard.set(model, forKey: "custom.api.model") } }
    @Published private(set) var apiKey: String
    let presets = ["gpt-4o", "gpt-4o-mini", "claude-3-5-sonnet", "gemini-2.0-flash"]

    private init() {
        baseURL = UserDefaults.standard.string(forKey: "custom.api.baseURL") ?? "https://api.openai.com/v1"
        model = UserDefaults.standard.string(forKey: "custom.api.model") ?? "gpt-4o"
        apiKey = Self.readKey() ?? ""
    }

    func setAPIKey(_ value: String) {
        apiKey = value
        let query: [String: Any] = [kSecClass as String: kSecClassGenericPassword,
                                    kSecAttrAccount as String: "custom-api-key",
                                    kSecValueData as String: Data(value.utf8)]
        SecItemDelete(query as CFDictionary)
        if !value.isEmpty { SecItemAdd(query as CFDictionary, nil) }
    }

    private static func readKey() -> String? {
        let query: [String: Any] = [kSecClass as String: kSecClassGenericPassword,
                                    kSecAttrAccount as String: "custom-api-key",
                                    kSecReturnData as String: true,
                                    kSecMatchLimit as String: kSecMatchLimitOne]
        var result: CFTypeRef?
        guard SecItemCopyMatching(query as CFDictionary, &result) == errSecSuccess,
              let data = result as? Data else { return nil }
        return String(data: data, encoding: .utf8)
    }
}

struct APISettingsRow: View {
    var body: some View {
        NavigationLink {
            APISettingsView()
        } label: {
            Label("API and model", systemImage: "network")
        }
        .accessibilityIdentifier("profile.apiSettings")
    }
}

struct APISettingsView: View {
    @ObservedObject private var configuration = APIConfiguration.shared
    @State private var key = APIConfiguration.shared.apiKey

    var body: some View {
        Form {
            Section("Connection") {
                TextField("API base URL", text: $configuration.baseURL)
                    .textInputAutocapitalization(.never)
                    .keyboardType(.URL)
                    .autocorrectionDisabled()
                SecureField("API key", text: $key)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .onChange(of: key) { _, value in configuration.setAPIKey(value) }
            }
            Section("Model") {
                Picker("Preset", selection: $configuration.model) {
                    ForEach(configuration.presets, id: \.self) { Text($0).tag($0) }
                }
                TextField("Custom model name", text: $configuration.model)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
            }
            Section {
                Button("Restore defaults", role: .destructive) {
                    configuration.baseURL = "https://api.openai.com/v1"
                    configuration.model = "gpt-4o"
                    key = ""
                    configuration.setAPIKey("")
                }
            }
            Section {
                Text("Settings are stored locally. The API key is kept in the iOS Keychain. Network requests are not enabled in this recovered build.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
        .navigationTitle("API and model")
    }
}
