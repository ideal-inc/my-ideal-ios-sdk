import Foundation

struct PopularBrandsByCategory: Decodable {
    var category: String
    var brands: [PopularBrand]
}

extension PopularBrandsByCategory {
    struct PopularBrand: Decodable {
        var displayName: String
        var brandNames: [String]
    }
}

@available(iOS 16.0, *)
protocol PopularBrandsByCategoryProtocol {
    static func getList() async throws -> [PopularBrandsByCategory]
}

@available(iOS 16.0, *)
extension PopularBrandsByCategory: PopularBrandsByCategoryProtocol {
    static func getList() async throws -> [PopularBrandsByCategory] {
        let response = try await API.fetch(
            path: "/brands/popular-by-category",
            responseBodyType: [PopularBrandsByCategory].self
        )

        switch response {
        case .noContent: throw FetchError.noContent
        case let .ok(body): return body
        }
    }
}
