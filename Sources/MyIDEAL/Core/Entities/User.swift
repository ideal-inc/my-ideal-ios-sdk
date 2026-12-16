import Foundation

struct User: Decodable {
    var id: String
    var mwcCustomerNo: String?
}

@available(iOS 16.0, *)
protocol UserProtocol: Sendable {
    static func post(requestBody: User.Postable, auth: any AuthProtocol) async throws
    static func getMe(auth: any AuthProtocol) async throws -> User.GetResult?
    static func deleteMe(auth: any AuthProtocol) async throws
    static func linkMe(requestBody: User.Linkable, auth: any AuthProtocol) async throws
}

@available(iOS 16.0, *)
extension User: UserProtocol {
    struct Postable: Encodable {
        var temporaryUserId: String
    }

    struct Linkable: Encodable {
        var id: String
    }

    enum GetResult {
        case notFound, found(user: User)
    }

    static func post(requestBody: Postable, auth: any AuthProtocol) async throws {
        guard let userCredentials = try await auth.loadUserCredentials() else {
            throw FetchError.noCredentials(type: .user)
        }

        try await API.fetch(
            method: .post,
            path: "/users",
            accessToken: userCredentials.accessToken,
            requestBody: requestBody
        )
    }

    static func getMe(auth: any AuthProtocol) async throws -> GetResult? {
        if let userCredentials = try await auth.loadUserCredentials() {
            let response = try await API.fetch(
                path: "/users/me",
                accessToken: userCredentials.accessToken,
                responseBodyType: User.self
            )
            switch response {
            case .noContent: return .notFound
            case let .ok(body): return .found(user: body)
            }
        } else {
            return nil
        }
    }

    static func deleteMe(auth: any AuthProtocol) async throws {
        guard let userCredentials = try await auth.loadUserCredentials() else {
            throw FetchError.noCredentials(type: .user)
        }

        try await API.fetch(method: .delete, path: "/users/me", accessToken: userCredentials.accessToken)
    }

    static func linkMe(requestBody: Linkable, auth: any AuthProtocol) async throws {
        guard let userCredentials = try await auth.loadUserCredentials() else {
            throw FetchError.noCredentials(type: .user)
        }

        try await API.fetch(
            method: .put,
            path: "/users/me/link/\(MyIDEALUtils.settings.site)",
            accessToken: userCredentials.accessToken,
            requestBody: requestBody
        )
    }
}
