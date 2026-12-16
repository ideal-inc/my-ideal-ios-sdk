import Foundation

struct RegisteredShoes: Decodable {
    var contents: [Content]
}

extension RegisteredShoes {
    struct Content: Decodable {
        var id: String
        var imageUrl: String?
        var brandName: String
        var title: String
        var sizeName: String
        var isSample: Bool
        var heelHeightCategory: String?
    }
}

@available(iOS 16.0, *)
protocol RegisteredShoesProtocol {
    static func get(auth: any AuthProtocol) async throws -> RegisteredShoes
    static func post(requestBody: RegisteredShoes.Postable, auth: any AuthProtocol) async throws
    static func delete(id: String, auth: any AuthProtocol) async throws
}

@available(iOS 16.0, *)
extension RegisteredShoes: RegisteredShoesProtocol {
    struct Postable: Encodable {
        var variantId: String
    }

    static func get(auth: any AuthProtocol) async throws -> RegisteredShoes {
        guard let credential = try await Credential.resolve(auth: auth) else {
            throw FetchError.noCredentials()
        }

        let response = try await API.fetch(
            path: credential.path("/me/my/pumps"),
            accessToken: credential.accessToken,
            responseBodyType: RegisteredShoes.self
        )

        switch response {
        case .noContent: throw FetchError.noContent
        case let .ok(body): return body
        }
    }

    static func post(requestBody: Postable, auth: any AuthProtocol) async throws {
        guard let credential = try await Credential.resolve(auth: auth) else {
            throw FetchError.noCredentials()
        }

        try await API.fetch(
            method: .post,
            path: credential.path("/me/my/pumps"),
            accessToken: credential.accessToken,
            requestBody: requestBody
        )
    }

    static func delete(id: String, auth: any AuthProtocol) async throws {
        guard let credential = try await Credential.resolve(auth: auth) else {
            throw FetchError.noCredentials()
        }

        try await API.fetch(
            method: .delete,
            path: credential.path("/me/my/pumps/\(id)"),
            accessToken: credential.accessToken
        )
    }
}
