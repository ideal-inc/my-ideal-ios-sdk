import Foundation

@available(iOS 16.0, *)
protocol ElasticsearchProtocol {
    static func post(_ requestBody: Elasticsearch.RequestBody) async throws -> Elasticsearch.ResponseBody
}

@available(iOS 16.0, *)
enum Elasticsearch: ElasticsearchProtocol {
    static func post(_ requestBody: RequestBody) async throws -> ResponseBody {
        let response = try await API.fetch(
            method: .post,
            path: "/search/mwc_product_variants/_search",
            requestBody: requestBody,
            responseBodyType: ResponseBody.self
        )

        switch response {
        case .noContent: throw FetchError.noContent
        case let .ok(body): return body
        }
    }
}

@available(iOS 16.0, *)
extension Elasticsearch {
    struct RequestBody: Encodable {
        var query: Query
        var collapse: Collapse?
        var aggs: Aggs?
        var sort: [SortCondition]
        var size: Int?
        var from: Int?
        var _source: [Field]
    }

    struct ResponseBody: Decodable {
        var hits: Hits
        var aggregations: Aggregations?
    }

    static func escapeQueryString(_ string: String) -> String {
        // https://www.elastic.co/docs/reference/query-languages/query-dsl/query-dsl-query-string-query#_reserved_characters
        let reservedCharacters = [
            "\\",
            "/",
            "+",
            "-",
            "=",
            "&&",
            "||",
            ">",
            "<",
            "!",
            "(",
            ")",
            "{",
            "}",
            "[",
            "]",
            "^",
            "\"",
            "~",
            "*",
            "?",
            ":",
        ]

        return reservedCharacters.reduce(string) { result, character in
            result.replacingOccurrences(of: character, with: "\\" + character)
        }
    }
}

// swiftlint:disable nesting
@available(iOS 16.0, *)
extension Elasticsearch.RequestBody {
    struct Query: Encodable {
        var bool: BoolQuery

        struct BoolQuery: Encodable {
            var must: [MustQuery]?
            var mustNot: [MustQuery]?
        }

        enum MustQuery: Encodable {
            case match(FieldQuery), matchPhrase(FieldQuery), term(FieldQuery), queryString(FieldsQuery), exists(Field)

            enum CodingKeys: String, CodingKey {
                case match
                case matchPhrase
                case term
                case queryString
                case exists
            }

            func encode(to encoder: Encoder) throws {
                var container = encoder.container(keyedBy: CodingKeys.self)
                switch self {
                case let .match(field):
                    try container.encode(field, forKey: .match)
                case let .matchPhrase(field):
                    try container.encode(field, forKey: .matchPhrase)
                case let .term(field):
                    try container.encode(field, forKey: .term)
                case let .queryString(fields):
                    try container.encode(fields, forKey: .queryString)
                case let .exists(field):
                    try container.encode(["field": field], forKey: .exists)
                }
            }
        }

        /// NOTE: [Field: FieldQueryValue] だと期待通りにエンコードされない。
        /// https://qiita.com/YOCKOW/items/790c381bed1df112d61f
        struct FieldQuery: Encodable {
            var field: Field
            var value: FieldQueryValue

            func encode(to encoder: Encoder) throws {
                var container = encoder.singleValueContainer()
                return try container.encode([field.rawValue: value])
            }
        }

        struct FieldsQuery: Encodable {
            var fields: [Field]
            var query: String
        }

        enum FieldQueryValue: Encodable {
            case string(String), bool(Bool)

            func encode(to encoder: Encoder) throws {
                var container = encoder.singleValueContainer()
                switch self {
                case let .string(value):
                    try container.encode(value)
                case let .bool(value):
                    try container.encode(value)
                }
            }
        }
    }

    struct Collapse: Encodable {
        var field: Field
    }

    struct Aggs: Encodable {
        var uniqueVariantImageUrls: UniqueVariantImageUrls

        struct UniqueVariantImageUrls: Encodable {
            var cardinality: Field

            func encode(to encoder: Encoder) throws {
                var container = encoder.singleValueContainer()
                return try container.encode(["cardinality": ["field": cardinality.rawValue]])
            }
        }
    }

    enum SortCondition: Encodable {
        case field(Field, Order), score

        func encode(to encoder: Encoder) throws {
            var container = encoder.singleValueContainer()
            switch self {
            case let .field(field, order):
                try container.encode([field.rawValue: order.rawValue])
            case .score:
                try container.encode("_score")
            }
        }

        enum Order: String, Encodable {
            case asc, desc
        }
    }

    enum Field: String, Encodable {
        case productId = "product_id"
        case productTitle = "product_title"
        case productVendor = "product_vendor"
        case productIsSampleMyPumps = "product_is_sample_my_pumps"
        case productType = "product_type"
        case productDescriptionHtml = "product_description_html"
        case productSex = "product_sex"
        case productTags = "product_tags"
        case variantColor = "variant_color"
        case variantColorTag = "variant_color_tag"
        case variantSizeTag = "variant_size_tag"
        case variantId = "variant_id"
        case variantImageUrl = "variant_image_url"
        case variantPopularity = "variant_popularity"
        case variantUpdatedAt = "variant_updated_at"
    }
}

@available(iOS 16.0, *)
extension Elasticsearch.ResponseBody {
    struct Hits: Decodable {
        var hits: [Hit]
    }

    struct Hit: Decodable {
        var _source: Source
    }

    struct Source: Decodable {
        var productId: String?
        var productTitle: String?
        var productVendor: String?
        var productType: String?
        var productSex: String?
        var productTags: [String]?
        var variantId: String?
        var variantSizeTag: String?
        var variantImageUrl: String?
        var variantColor: String?
    }

    struct Aggregations: Decodable {
        var uniqueVariantImageUrls: UniqueVariantImageUrls
    }

    struct UniqueVariantImageUrls: Decodable {
        var value: Int
    }
}

// swiftlint:enable nesting
