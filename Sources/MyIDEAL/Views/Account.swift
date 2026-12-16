import Foundation

/// IDEAL のアカウントを管理するクラス。
/// View 内での使用を想定している。
/// View 以外では Auth クラスを使用すること。
@available(iOS 16.0, *)
@MainActor
final class Account: ObservableObject {
    @Published private(set) var isLoading: Bool
    @Published private(set) var isAuthenticated: Bool
    @Published private(set) var recommendationStatus: RecommendationStatus?
    private var loadingCount: Int = 0 {
        didSet {
            isLoading = loadingCount > 0
        }
    }

    private let auth: any AuthProtocol
    private let temporaryUser: any TemporaryUserProtocol.Type
    private let user: any UserProtocol.Type
    private let sizeRecommend: any SizeRecommendProtocol.Type
    private let accessLog: any AccessLogProtocol.Type
    private let userDefaults: UserDefaults

    init(
        isLoading: Bool = true,
        isAuthenticated: Bool = false,
        recommendationStatus: RecommendationStatus? = nil,
        auth: any AuthProtocol = Auth.shared,
        temporaryUser: any TemporaryUserProtocol.Type = TemporaryUser.self,
        user: any UserProtocol.Type = User.self,
        sizeRecommend: any SizeRecommendProtocol.Type = SizeRecommend.self,
        accessLog: any AccessLogProtocol.Type = AccessLog.self,
        userDefaults: UserDefaults = .standard
    ) {
        self.isLoading = isLoading
        self.isAuthenticated = isAuthenticated
        self.recommendationStatus = recommendationStatus
        self.auth = auth
        self.temporaryUser = temporaryUser
        self.user = user
        self.sizeRecommend = sizeRecommend
        self.accessLog = accessLog
        self.userDefaults = userDefaults
    }

    func setup(ec: EC) async throws {
        loadingCount += 1
        defer {
            loadingCount -= 1
        }

        let isSubsequentRun = userDefaults.bool(forKey: "IsSubsequentRun")

        if isSubsequentRun {
            isAuthenticated = try await auth.hasUserCredentials()
        } else {
            // NOTE: 初めてアプリを起動された場合は全ての認証情報を削除する
            userDefaults.set(true, forKey: "IsSubsequentRun")
            auth.clearTemporaryUserToken()
            try await auth.clearUserCredentials()
            isAuthenticated = false
        }

        let temporaryUserToken = auth.loadTemporaryUserToken()
        if !isAuthenticated, temporaryUserToken == nil {
            // NOTE: いずれの認証情報もない場合は仮アカウントを作成する。アプリの初回起動以外にも、
            // 暗号化なしバックアップからの機種変更等で Keychain のデータが消える可能性がある
            let createdTemporaryUser = try await temporaryUser
                .post(requestBody: TemporaryUser.Postable(mwcCustomerNo: ec.userId))
            try auth.storeTemporaryUserToken(createdTemporaryUser.jwt)
        } else if isAuthenticated, temporaryUserToken != nil {
            // NOTE: 両方の認証情報が存在する場合は仮アカウントのトークンを削除する
            auth.clearTemporaryUserToken()
        }

        try await updateStates(ec: ec)
    }

    func login(signUp: Bool = false, ec: EC) async throws {
        loadingCount += 1
        defer {
            loadingCount -= 1
        }

        guard try await auth.login(signUp: signUp) else {
            return
        }

        guard let result = try await user.getMe(auth: auth) else {
            throw CommonError.unexpectedCondition("User.getMe() の戻り値が nil です。")
        }

        switch result {
        case .notFound:
            // NOTE: アカウントが My IDEAL のサーバー上に存在しない場合は POST する
            // EC にログイン済みである場合は仮アカウントが EC アカウントと接続済みなので、
            // この場合はアカウントの接続については考えなくて良い
            guard let fetchedTemporaryUser = try await temporaryUser.getMe(auth: auth) else {
                throw CommonError.unexpectedCondition("TemporaryUser.getMe() の戻り値が nil です。")
            }
            try await user.post(requestBody: User.Postable(temporaryUserId: fetchedTemporaryUser.id), auth: auth)

        case let .found(fetchedUser):
            // NOTE: アカウントが EC のアカウントと未接続の場合は、接続する
            if let ecUserId = ec.userId, fetchedUser.mwcCustomerNo != ecUserId {
                try await user.linkMe(requestBody: User.Linkable(id: ecUserId), auth: auth)
            }
        }

        auth.clearTemporaryUserToken()
        isAuthenticated = true
        try await updateStates(ec: ec)
    }

    func logout(ec: EC) async throws {
        loadingCount += 1
        defer {
            loadingCount -= 1
        }

        guard try await auth.logout() else {
            return
        }

        let createdTemporaryUser = try await temporaryUser
            .post(requestBody: TemporaryUser.Postable(mwcCustomerNo: ec.userId))
        try auth.storeTemporaryUserToken(createdTemporaryUser.jwt)
        isAuthenticated = false
        try await updateStates(ec: ec)
    }

    func linkAccounts(ec: EC) async throws {
        guard let ecUserId = ec.userId else { return }

        loadingCount += 1
        defer {
            loadingCount -= 1
        }

        async let fetchedTemporaryUser = temporaryUser.getMe(auth: auth)
        async let fetchedUser = user.getMe(auth: auth)

        // NOTE: IDEAL の仮アカウントが EC のアカウントと未接続の場合は、接続する
        if let fetchedTemporaryUser = try await fetchedTemporaryUser,
           fetchedTemporaryUser.mwcCustomerNo != ecUserId {
            try await temporaryUser.linkMe(requestBody: TemporaryUser.Linkable(id: ecUserId), auth: auth)
            try await updateStates(ec: ec)
        }

        // NOTE: IDEAL のアカウントが EC のアカウントと未接続の場合は、接続する
        else if let result = try await fetchedUser, case let .found(fetchedUser) = result,
                fetchedUser.mwcCustomerNo != ecUserId {
            try await user.linkMe(requestBody: User.Linkable(id: ecUserId), auth: auth)
            try await updateStates(ec: ec)
        }
    }

    func mutate(ec: EC) async throws {
        loadingCount += 1
        defer {
            loadingCount -= 1
        }

        try await updateStates(ec: ec)
    }

    private func updateStates(ec: EC) async throws {
        // MARK: recommendationStatus の更新

        do {
            let result = try await sizeRecommend.get(handle: ec.handle, auth: auth)
            switch result {
            case .notFound: recommendationStatus = nil
            case let .found(fetchedSizeRecommend): recommendationStatus = .recommended(fetchedSizeRecommend)
            }
        } catch let error as FetchError {
            if case let .serverError(_, _, _, message) = error, message == "no my pumps in size range" {
                recommendationStatus = .unrecommendable
            } else {
                throw error
            }
        }

        // MARK: アクセスログの計測

        var contentType: AccessLog.ContentType

        if let recommendationStatus, case let .recommended(fetchedSizeRecommend) = recommendationStatus {
            let hasComparison = !fetchedSizeRecommend.shoeCompareSizeCandidates.isEmpty
            contentType = hasComparison ? .sizeRecommendAndCompare : .sizeRecommend
        } else {
            contentType = .banner
        }

        try await accessLog.post(
            requestBody: AccessLog.Postable(
                contentType: contentType,
                productHandle: ec.handle,
                site: MyIDEALUtils.settings.site,
                userProperties: AccessLog.UserProperties(mwcCustomerNo: ec.userId)
            ),
            auth: auth
        )
    }
}

@available(iOS 16.0, *)
extension Account {
    enum RecommendationStatus {
        case recommended(SizeRecommend)
        case unrecommendable
    }
}
