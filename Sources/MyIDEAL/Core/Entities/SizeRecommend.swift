import Foundation

struct SizeRecommend: Decodable {
    var recommendedSize: ShoeSize?
    var shoeCompareSizeCandidates: [ShoeSize]
    var compareResults: [String: CompareResultValue]?
}

extension SizeRecommend {
    static let compareResultValues = ["small", "a_little_small", "same", "a_little_large", "large"]

    struct ShoeSize: Decodable {
        var name: String
        var tag: String
    }

    /// NOTE: 手計測の商品は width のみになる
    struct CompareResultValue: Decodable {
        var toe: String?
        var width: String
        var heel: String?
    }

    enum GetResult {
        case notFound, found(sizeRecommend: SizeRecommend)
    }
}

@available(iOS 16.0, *)
protocol SizeRecommendProtocol {
    static func get(handle: String, auth: any AuthProtocol) async throws -> SizeRecommend.GetResult
}

@available(iOS 16.0, *)
extension SizeRecommend: SizeRecommendProtocol {
    static func get(handle: String, auth: any AuthProtocol) async throws -> GetResult {
        guard let credential = try await Credential.resolve(auth: auth) else {
            throw FetchError.noCredentials()
        }

        let response = try await API.fetch(
            path: credential.path("/me/shoe/size/recommend/\(handle)"),
            parameters: ["platform": "ios"],
            accessToken: credential.accessToken,
            responseBodyType: SizeRecommend.self
        )

        switch response {
        case .noContent: return .notFound
        case let .ok(body): return .found(sizeRecommend: body)
        }
    }
}
