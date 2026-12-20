import Foundation
import Combine
import Security

struct RemoteConnector: Identifiable, Decodable, Hashable {
    let id: String
    let name: String
    let connectorKind: String
    let deviceOS: String?
    let status: String

    enum CodingKeys: String, CodingKey {
        case id, name, connectorKind, deviceOS = "deviceOs", status
    }
}

struct RemoteSession: Identifiable, Hashable {
    let id: String
    let connectorID: String
    let connectorStatus: String
    let runtime: String
    let title: String
    let cwd: String
    let status: String
    let unread: Bool

    init?(dictionary: [String: Any]) {
        guard let id = dictionary["id"] as? String,
              let connectorID = (dictionary["connectorId"] ?? dictionary["connectorID"]) as? String else { return nil }
        self.id = id
        self.connectorID = connectorID
        self.connectorStatus = dictionary["connectorStatus"] as? String ?? "offline"
        self.runtime = dictionary["runtime"] as? String ?? "agent"
        self.title = dictionary["title"] as? String ?? "Untitled Agent"
        self.cwd = dictionary["cwd"] as? String ?? ""
        self.status = dictionary["status"] as? String ?? "idle"
        self.unread = dictionary["unread"] as? Bool ?? false
    }
}

struct RemoteTimelineItem: Identifiable, Hashable {
    let id: String
    let role: String
    let text: String
    let status: String
    let order: Int
}

enum RemoteControlError: LocalizedError {
    case invalidURL
    case unauthorized
    case server(String)
    case invalidResponse

    var errorDescription: String? {
        switch self {
        case .invalidURL: return "The Agents Anywhere URL is invalid."
        case .unauthorized: return "Sign-in expired. Sign in again on this device."
        case .server(let message): return message
        case .invalidResponse: return "Agents Anywhere returned an invalid response."
        }
    }
}

@MainActor
final class RemoteControlService: ObservableObject {
    static let shared = RemoteControlService()

    @Published var baseURL: String {
        didSet { UserDefaults.standard.set(baseURL, forKey: "remoteControl.serverURL") }
    }
    @Published private(set) var isAuthenticated = false
    @Published private(set) var connectors: [RemoteConnector] = []
    @Published private(set) var sessions: [RemoteSession] = []
    @Published private(set) var lastError: String?

    private let keychainService = "dev.zongruichd.Recovered.remoteControl"
    private var accessToken: String?
    private var refreshToken: String?

    private init() {
        baseURL = UserDefaults.standard.string(forKey: "remoteControl.serverURL") ?? "https://aga.zongtech.xyz"
        accessToken = readKey("access")
        refreshToken = readKey("refresh")
        isAuthenticated = accessToken != nil
    }

    func login(serverURL: String, email: String, password: String) async -> Bool {
        baseURL = serverURL.trimmingCharacters(in: .whitespacesAndNewlines).trimmingCharacters(in: CharacterSet(charactersIn: "/"))
        lastError = nil
        do {
            let data = try await request(path: "/api/v2/auth/login", method: "POST", body: [
                "email": email,
                "password": password
            ], authenticated: false)
            guard let object = try JSONSerialization.jsonObject(with: data) as? [String: Any],
                  let access = object["accessToken"] as? String else { throw RemoteControlError.invalidResponse }
            accessToken = access
            saveKey(access, name: "access")
            isAuthenticated = true
            if let refresh = object["refreshToken"] as? String {
                refreshToken = refresh
                saveKey(refresh, name: "refresh")
            }
            await refresh()
            return true
        } catch {
            lastError = error.localizedDescription
            return false
        }
    }

    func logout() {
        accessToken = nil
        refreshToken = nil
        isAuthenticated = false
        connectors = []
        sessions = []
        deleteKey("access")
        deleteKey("refresh")
    }

    func refresh() async {
        guard accessToken != nil else { return }
        do {
            let connectorData = try await request(path: "/api/v2/connectors", method: "GET")
            let connectorEnvelope = try JSONDecoder().decode(ConnectorEnvelope.self, from: connectorData)
            let sessionData = try await request(path: "/api/v2/sessions/list", method: "GET")
            connectors = connectorEnvelope.connectors
            sessions = parseSessions(sessionData)
            lastError = nil
        } catch RemoteControlError.unauthorized {
            logout()
            lastError = RemoteControlError.unauthorized.localizedDescription
        } catch {
            lastError = error.localizedDescription
        }
    }

    func timeline(for sessionID: String) async throws -> [RemoteTimelineItem] {
        let data = try await request(path: "/api/v2/sessions/\(sessionID)/timeline", method: "GET")
        guard let object = try JSONSerialization.jsonObject(with: data) as? [String: Any],
              let values = object["items"] as? [[String: Any]] else { return [] }
        return values.compactMap { item in
            guard let id = item["id"] as? String else { return nil }
            let role = item["role"] as? String ?? "system"
            let status = item["status"] as? String ?? "done"
            let order = item["orderSeq"] as? Int ?? 0
            let text = readableContent(item["content"])
            guard !text.isEmpty else { return nil }
            return RemoteTimelineItem(id: id, role: role, text: text, status: status, order: order)
        }.sorted { $0.order < $1.order }
    }

    func sendMessage(sessionID: String, content: String) async throws {
        _ = try await request(path: "/api/v2/sessions/\(sessionID)/runtime/messages", method: "POST", body: [
            "content": content,
            "queue": "auto"
        ])
    }

    func interrupt(sessionID: String) async throws {
        _ = try await request(path: "/api/v2/sessions/\(sessionID)/runtime/interrupt", method: "POST")
    }

    func setTakeover(sessionID: String, enabled: Bool) async throws {
        _ = try await request(path: "/api/v2/sessions/\(sessionID)/takeover", method: enabled ? "POST" : "DELETE")
    }

    private struct ConnectorEnvelope: Decodable {
        let connectors: [RemoteConnector]
    }

    private func parseSessions(_ data: Data) -> [RemoteSession] {
        guard let object = try? JSONSerialization.jsonObject(with: data) as? [String: Any] else { return [] }
        let values = (object["sessions"] as? [[String: Any]])
            ?? (object["items"] as? [[String: Any]])
            ?? (object["data"] as? [[String: Any]])
            ?? []
        return values.compactMap(RemoteSession.init(dictionary:))
    }

    private func readableContent(_ value: Any?) -> String {
        if let string = value as? String { return string }
        if let array = value as? [Any] {
            return array.map(readableContent).filter { !$0.isEmpty }.joined(separator: "\n")
        }
        if let object = value as? [String: Any] {
            for key in ["text", "content", "message", "value", "title"] {
                if let text = object[key] {
                    let result = readableContent(text)
                    if !result.isEmpty { return result }
                }
            }
            if let data = try? JSONSerialization.data(withJSONObject: object),
               let result = String(data: data, encoding: .utf8) { return result }
        }
        return ""
    }

    private func request(path: String, method: String, body: [String: Any]? = nil, authenticated: Bool = true) async throws -> Data {
        guard let url = URL(string: baseURL + path) else { throw RemoteControlError.invalidURL }
        var request = URLRequest(url: url)
        request.httpMethod = method
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        if authenticated, let accessToken { request.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization") }
        if let body { request.httpBody = try JSONSerialization.data(withJSONObject: body) }
        let (data, response) = try await URLSession.shared.data(for: request)
        guard let http = response as? HTTPURLResponse else { throw RemoteControlError.invalidResponse }
        if http.statusCode == 401 { throw RemoteControlError.unauthorized }
        guard (200..<300).contains(http.statusCode) else {
            let message = (try? JSONSerialization.jsonObject(with: data) as? [String: Any])?["detail"] as? String
                ?? HTTPURLResponse.localizedString(forStatusCode: http.statusCode)
            throw RemoteControlError.server(message)
        }
        return data
    }

    private func saveKey(_ value: String, name: String) {
        let query: [String: Any] = [kSecClass as String: kSecClassGenericPassword,
                                    kSecAttrService as String: keychainService,
                                    kSecAttrAccount as String: name,
                                    kSecValueData as String: Data(value.utf8)]
        SecItemDelete(query as CFDictionary)
        SecItemAdd(query as CFDictionary, nil)
    }

    private func readKey(_ name: String) -> String? {
        let query: [String: Any] = [kSecClass as String: kSecClassGenericPassword,
                                    kSecAttrService as String: keychainService,
                                    kSecAttrAccount as String: name,
                                    kSecReturnData as String: true,
                                    kSecMatchLimit as String: kSecMatchLimitOne]
        var result: CFTypeRef?
        guard SecItemCopyMatching(query as CFDictionary, &result) == errSecSuccess,
              let data = result as? Data else { return nil }
        return String(data: data, encoding: .utf8)
    }

    private func deleteKey(_ name: String) {
        let query: [String: Any] = [kSecClass as String: kSecClassGenericPassword,
                                    kSecAttrService as String: keychainService,
                                    kSecAttrAccount as String: name]
        SecItemDelete(query as CFDictionary)
    }
}
