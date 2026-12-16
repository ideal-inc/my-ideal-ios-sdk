internal import Auth0
internal import SimpleKeychain

@available(iOS 16.0, *)
protocol AuthProtocol {
    func login(signUp: Bool) async throws -> Bool
    func logout() async throws -> Bool
    func storeTemporaryUserToken(_ token: String) throws
    func loadTemporaryUserToken() -> String?
    func clearTemporaryUserToken()
    func loadUserCredentials() async throws -> Credentials?
    func hasUserCredentials() async throws -> Bool
    func clearUserCredentials() async throws
}

/// IDEAL の認証・認可を管理するアクター。
/// 主に Entity 内での使用を想定している。
@available(iOS 16.0, *)
actor Auth: AuthProtocol {
    static let shared = Auth()

    private static let temporaryUserTokenKey = "temporary-user-token"
    private static let storage = SimpleKeychain(service: "com.ideal.MyIDEAL")

    private var _application: Auth0Application?
    private var _credentialsManager: CredentialsManager?

    private func getApplication() async throws -> Auth0Application {
        if let _application {
            return _application
        }
        let fetched = try await Auth0Application.get(site: MyIDEALUtils.settings.site)
        _application = fetched
        return fetched
    }

    private func getCredentialsManager() async throws -> CredentialsManager {
        if let _credentialsManager {
            return _credentialsManager
        }
        let application = try await getApplication()
        let manager = CredentialsManager(
            authentication: Auth0.authentication(clientId: application.clientId, domain: application.domain),
            storage: Self.storage
        )
        _credentialsManager = manager
        return manager
    }

    private func makeWebAuth(application: Auth0Application) -> WebAuth {
        let webAuth = Auth0.webAuth(clientId: application.clientId, domain: application.domain)
        if application.useClaimedHttpsUriRedirection {
            return webAuth.useHTTPS()
        }
        return webAuth
    }

    func login(signUp: Bool = false) async throws -> Bool {
        do {
            let application = try await getApplication()
            let credentials = try await makeWebAuth(application: application)
                .scope("openid offline_access")
                .audience(application.audience)
                .parameters(["screen_hint": signUp ? "signup" : ""])
                .start()
            try await getCredentialsManager()
                .store(credentials: credentials)
            return true

        } catch WebAuthError.userCancelled {
            return false
        } catch let error as WebAuthError {
            // claimed HTTPS URI 使用時、Auth0 の認可確認プロンプトで「拒否」を選ぶと
            // access_denied が返る。これはユーザーのキャンセルと同義なのでエラーにしない。
            if let cause = error.cause as? AuthenticationError, cause.isAccessDenied {
                return false
            }
            throw error
        }
    }

    func logout() async throws -> Bool {
        do {
            let application = try await getApplication()
            try await makeWebAuth(application: application)
                .logout()
            try await clearUserCredentials()
            return true

        } catch WebAuthError.userCancelled {
            return false
        }
    }

    nonisolated func storeTemporaryUserToken(_ token: String) throws {
        try Self.storage.set(token, forKey: Self.temporaryUserTokenKey)
    }

    nonisolated func loadTemporaryUserToken() -> String? {
        try? Self.storage.string(forKey: Self.temporaryUserTokenKey)
    }

    nonisolated func clearTemporaryUserToken() {
        try? Self.storage.deleteItem(forKey: Self.temporaryUserTokenKey)
    }

    func loadUserCredentials() async throws -> Credentials? {
        let manager = try await getCredentialsManager()
        return try? await manager.credentials()
    }

    func hasUserCredentials() async throws -> Bool {
        try await loadUserCredentials() != nil
    }

    func clearUserCredentials() async throws {
        let manager = try await getCredentialsManager()
        do {
            try await manager.revoke()
        } catch {
            // NOTE: 失効に失敗しても端末上の認証情報は必ず削除する
            do {
                try manager.clear()
            } catch SimpleKeychainError.itemNotFound {}
        }
    }
}
