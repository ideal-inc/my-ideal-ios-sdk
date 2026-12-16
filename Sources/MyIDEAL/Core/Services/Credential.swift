import Foundation

/// 解決済みの認証情報。どちらのアカウントとして通信するかと、そのアクセストークンを持つ。
///
/// 本アカウントと仮アカウントで同じ機能を提供するエンドポイントで使う。
/// 片方のアカウントしか使わないエンドポイントでは、Auth から直接読むこと。
@available(iOS 16.0, *)
struct Credential {
    var userType: UserType
    var accessToken: String

    static func resolve(auth: any AuthProtocol) async throws -> Credential? {
        if let userCredentials = try await auth.loadUserCredentials() {
            return Credential(userType: .user, accessToken: userCredentials.accessToken)
        }
        if let temporaryUserToken = auth.loadTemporaryUserToken() {
            return Credential(userType: .temporaryUser, accessToken: temporaryUserToken)
        }
        return nil
    }

    /// アカウント種別を展開したパスを組み立てる。
    /// - Parameter suffix: `/users` または `/temporary-users` に続くパス。
    func path(_ suffix: APIPath) -> APIPath {
        "/\(userType.rawValue)\(suffix)"
    }
}

@available(iOS 16.0, *)
extension Credential {
    enum UserType: String {
        case user = "users"
        case temporaryUser = "temporary-users"
    }
}
