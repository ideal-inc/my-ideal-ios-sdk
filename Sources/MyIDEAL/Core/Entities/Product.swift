import Foundation

struct Product: Decodable {
    var id: String
    var handle: String
    var allowedContents: [AllowedContent]
    var sex: Sex?
}

extension Product {
    enum AllowedContent: String, Decodable {
        case sizeRecommend = "size_recommend"
        case sizeCompare = "size_compare"
    }

    enum Sex: String, Decodable {
        case men
        case women
        case unisex
        case boys
        case girls
        case kids
    }
}

@available(iOS 16.0, *)
protocol ProductProtocol {
    static func get(handle: String) async throws -> Product.GetResult
}

@available(iOS 16.0, *)
extension Product: ProductProtocol {
    enum GetResult {
        case notFound, found(product: Product)
    }

    static func get(handle: String) async throws -> GetResult {
        let response = try await API.fetch(path: "/products/\(handle)", responseBodyType: Product.self)

        switch response {
        case .noContent: return .notFound
        case let .ok(body): return .found(product: body)
        }
    }
}
