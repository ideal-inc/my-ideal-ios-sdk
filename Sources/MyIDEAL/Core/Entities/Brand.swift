import Foundation

struct Brand: Decodable {
    var id: String
    var brandName: String
    var nameEn: String
    var nameJp: String
}

@available(iOS 16.0, *)
protocol BrandProtocol {
    static func getList(limit: Int?, sampleOnly: Bool, category: String?) async throws -> Brand.List
}

@available(iOS 16.0, *)
extension Brand: BrandProtocol {
    struct List: Decodable {
        var brands: [Brand]
    }

    static func getList(limit: Int?, sampleOnly: Bool, category: String?) async throws -> Brand.List {
        let parameters: [String: String?] = [
            "limit": limit == nil ? nil : String(limit!),
            "only_contains_sample_my_pumps": String(sampleOnly),
            "category": category,
        ]
        let response = try await API.fetch(path: "/brands", parameters: parameters, responseBodyType: Brand.List.self)

        switch response {
        case .noContent: throw FetchError.noContent
        case let .ok(body): return body
        }
    }
}
