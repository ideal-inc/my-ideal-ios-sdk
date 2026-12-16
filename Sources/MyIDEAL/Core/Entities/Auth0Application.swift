import Foundation

struct Auth0Application: Decodable {
    var clientId: String
    var domain: String
    var audience: String
    var useClaimedHttpsUriRedirection: Bool
}

@available(iOS 16.0, *)
protocol Auth0ApplicationProtocol {
    static func get(site: String) async throws -> Auth0Application
}

@available(iOS 16.0, *)
extension Auth0Application: Auth0ApplicationProtocol {
    static func get(site: String) async throws -> Auth0Application {
        let response = try await API.fetch(
            path: "/tenants/\(site)/config/auth0",
            parameters: ["platform": "ios"],
            responseBodyType: Auth0Application.self
        )

        switch response {
        case .noContent: throw FetchError.noContent
        case let .ok(body): return body
        }
    }
}
