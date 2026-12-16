import Foundation

struct TemporaryUser: Decodable {
    var id: String
    var mwcCustomerNo: String?
}

@available(iOS 16.0, *)
protocol TemporaryUserProtocol: Sendable {
    static func post(requestBody: TemporaryUser.Postable) async throws -> TemporaryUser.PostResult
    static func getMe(auth: any AuthProtocol) async throws -> TemporaryUser?
    static func linkMe(requestBody: TemporaryUser.Linkable, auth: any AuthProtocol) async throws
}

@available(iOS 16.0, *)
extension TemporaryUser: TemporaryUserProtocol {
    struct Postable: Encodable {
        var mwcCustomerNo: String?
    }

    struct PostResult: Decodable {
        var jwt: String
    }

    struct Linkable: Encodable {
        var id: String
    }

    static func post(requestBody: Postable) async throws -> PostResult {
        let response = try await API.fetch(
            method: .post,
            path: "/temporary-users",
            requestBody: requestBody,
            responseBodyType: PostResult.self
        )

        switch response {
        case .noContent: throw FetchError.noContent
        case let .ok(body): return body
        }
    }

    static func getMe(auth: any AuthProtocol) async throws -> TemporaryUser? {
        if let temporaryUserToken = auth.loadTemporaryUserToken() {
            let response = try await API.fetch(
                path: "/temporary-users/me",
                accessToken: temporaryUserToken,
                responseBodyType: TemporaryUser.self
            )
            switch response {
            case .noContent: throw FetchError.noContent
            case let .ok(body): return body
            }
        } else {
            return nil
        }
    }

    static func linkMe(requestBody: Linkable, auth: any AuthProtocol) async throws {
        guard let temporaryUserToken = auth.loadTemporaryUserToken() else {
            throw FetchError.noCredentials(type: .temporaryUser)
        }

        try await API.fetch(
            method: .put,
            path: "/temporary-users/me/link/\(MyIDEALUtils.settings.site)",
            accessToken: temporaryUserToken,
            requestBody: requestBody
        )
    }
}
