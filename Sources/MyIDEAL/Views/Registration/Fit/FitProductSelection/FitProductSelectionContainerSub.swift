import SwiftUI

@available(iOS 16.0, *)
struct FitProductSelectionContainerSub {
    private static var pageIndex = 0

    static func reset() {
        pageIndex = 0
    }

    // swiftlint:disable function_body_length
    static func query(
        form: SearchFilterForm,
        isAnIdeal: Bool,
        elasticsearch: any ElasticsearchProtocol.Type
    ) async throws -> (Int?, [FitProductSelection.ItemOption]) {
        var mustQuery: [Elasticsearch.RequestBody.Query.MustQuery] = [
            .queryString(.init(fields: [.productTags], query: "allow_mypumps")),
        ]

        if !form.keyword.isEmpty {
            mustQuery.append(buildKeywordQuery(form.keyword))
        }

        if !form.sexes.isEmpty {
            mustQuery.append(buildSexesQuery(form.sexes))
        }

        if !form.sizes.isEmpty {
            mustQuery.append(buildSizesQuery(form.sizes))
        }

        if !form.categories.isEmpty {
            mustQuery.append(buildCategoriesQuery(form.categories))
        }

        if !form.brandNames.isEmpty {
            mustQuery.append(buildBrandNamesQuery(form.brandNames))
        }

        if !form.heelHeightCategories.isEmpty {
            mustQuery.append(buildHeelHeightCategoriesQuery(form.heelHeightCategories))
        }

        if !form.colors.isEmpty {
            mustQuery.append(buildColorsQuery(form.colors))
        }

        if !form.toeCategories.isEmpty {
            mustQuery.append(buildToeCategoriesQuery(form.toeCategories))
        }

        if isAnIdeal, !form.widths.isEmpty {
            mustQuery.append(buildWidthsQuery(form.widths))
        }

        let sizePerRequest = 3 * 70 // NOTE: 3列 * 70行
        let result = try await elasticsearch.post(.init(
            query: .init(bool: .init(
                must: mustQuery,
                mustNot: [
                    .exists(.productIsSampleMyPumps),
                    .term(.init(field: .variantSizeTag, value: .string(SearchFilterForm.Size.unsupported))),
                ]
            )),
            collapse: .init(field: .variantImageUrl),
            aggs: .init(uniqueVariantImageUrls: .init(cardinality: .variantImageUrl)),
            sort: [.field(.variantPopularity, .desc), .field(.variantUpdatedAt, .desc), .score],
            size: sizePerRequest,
            from: pageIndex * sizePerRequest,
            _source: [
                .variantId,
                .variantColor,
                .productId,
                .variantImageUrl,
                .productVendor,
                .productTitle,
                .productTags,
            ]
        ))
        pageIndex += 1

        let resultCount = result.aggregations?.uniqueVariantImageUrls.value
        let items = try getItemOptions(result.hits.hits)

        return (resultCount, items)
    }
    // swiftlint:enable function_body_length
}

@available(iOS 16.0, *)
extension FitProductSelectionContainerSub {
    static func convertHeelHeightCategory(_ tag: String) -> String? {
        let dictionary: [String: String] = [
            "heel:0-2.5cm": "~2.5cm",
            "heel:2.5cm-4.5cm": "2.5~4.5cm",
            "heel:4.5cm-7.5cm": "4.5~7.5cm",
            "heel:7.5cm-": "7.5cm~",
        ]
        return dictionary[tag]
    }

    private static func buildKeywordQuery(_ keyword: String) -> Elasticsearch.RequestBody.Query.MustQuery {
        // NOTE: 区切りなしの /.../ は SwiftPM の Swift 5 モードではコンパイルできないため #/.../# で書く
        let space = #/(\u{20}|\u{3000})/# // NOTE: 半角スペース u{20} と全角スペース u{3000}
        let specialCharacter = #/^[!@#$%^&*()_+\-=\[\]{};':"\\|,.<>\/?]$/#

        return .queryString(.init(
            fields: [.productTitle, .productDescriptionHtml, .productVendor],
            query: keyword
                .split(separator: space)
                .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
                // NOTE: keywordが1文字の特殊記号の場合、空のtokenを持っていることが条件となり0件ヒットになってしまうため、queryには含めない
                .filter { !$0.isEmpty && $0.wholeMatch(of: specialCharacter) == nil }
                // NOTE: 予約文字が入る場合があるのでエスケープ
                .map { Elasticsearch.escapeQueryString($0) }
                .joined(separator: " AND ")
        ))
    }

    private static func buildSexesQuery(_ sexes: Set<SearchFilterForm.Sex>) -> Elasticsearch
        .RequestBody.Query.MustQuery {
        .queryString(.init(
            fields: [.productSex],
            query: Set(sexes.flatMap(\.queries))
                .joined(separator: " OR ")
        ))
    }

    private static func buildSizesQuery(_ sizes: Set<SearchFilterForm.Size>) -> Elasticsearch
        .RequestBody.Query.MustQuery {
        .queryString(.init(
            fields: [.variantSizeTag],
            query: sizes
                .map(\.query)
                .joined(separator: " OR ")
        ))
    }

    private static func buildCategoriesQuery(_ categories: Set<SearchFilterForm.Category>)
        -> Elasticsearch.RequestBody.Query.MustQuery {
        .queryString(.init(
            fields: [.productType],
            query: categories
                .map(\.query)
                .joined(separator: " OR ")
        ))
    }

    private static func buildBrandNamesQuery(_ brandNames: Set<String>) -> Elasticsearch.RequestBody.Query.MustQuery {
        .queryString(.init(
            fields: [.productVendor],
            query: brandNames
                .map { "\"\(Elasticsearch.escapeQueryString($0))\"" } // NOTE: 予約文字や空白が入る場合があるため、エスケープしつつ PHRASE 化
                .joined(separator: " OR ")
        ))
    }

    private static func buildHeelHeightCategoriesQuery(_ heelHeightCategories: Set<SearchFilterForm
            .HeelHeightCategory>) -> Elasticsearch.RequestBody.Query.MustQuery {
        .queryString(.init(
            fields: [.productTags],
            query: heelHeightCategories
                .map { Elasticsearch.escapeQueryString("heel:\($0.query)") } // NOTE: `:` と `-` が入るのでエスケープ
                .joined(separator: " OR ")
        ))
    }

    private static func buildColorsQuery(_ colors: Set<SearchFilterForm.Color>) -> Elasticsearch
        .RequestBody.Query.MustQuery {
        .queryString(.init(
            fields: [.variantColorTag],
            query: colors
                .map(\.query)
                .joined(separator: " OR ")
        ))
    }

    private static func buildToeCategoriesQuery(_ toeCategories: Set<SearchFilterForm
            .ToeCategory>) -> Elasticsearch.RequestBody.Query.MustQuery {
        .queryString(.init(
            fields: [.productTags],
            query: toeCategories
                .map { Elasticsearch.escapeQueryString("toe_shape:\($0.query)") } // NOTE: `:` が入るのでエスケープ
                .joined(separator: " OR ")
        ))
    }

    private static func buildWidthsQuery(_ widths: Set<SearchFilterForm.Width>) -> Elasticsearch
        .RequestBody.Query.MustQuery {
        .queryString(.init(
            fields: [.productTags],
            query: widths
                .map { Elasticsearch.escapeQueryString("an_ideal_width:\($0.query)") } // NOTE: `:` が入るのでエスケープ
                .joined(separator: " OR ")
        ))
    }

    private static func getItemOptions(_ hits: [Elasticsearch.ResponseBody.Hit]) throws
        -> [FitProductSelection.ItemOption] {
        try hits.map {
            guard let color = $0._source.variantColor,
                  let productId = $0._source.productId, let brandName = $0._source.productVendor,
                  let title = $0._source.productTitle else {
                throw CommonError.unexpectedCondition("$0._source に必要なプロパティが存在しません。")
            }
            let imageUrl: URL? = if let url = $0._source.variantImageUrl {
                URL(string: url)
            } else {
                nil
            }
            let heelHeightCategory: String? = if let tags = $0._source.productTags,
                                                 let heelTag = tags.first(where: { $0.starts(with: "heel:") }) {
                convertHeelHeightCategory(heelTag)
            } else {
                nil
            }

            return FitProductSelection.ItemOption(
                color: color,
                productId: productId,
                imageUrl: imageUrl,
                brandName: brandName,
                title: title,
                heelHeightCategory: heelHeightCategory
            )
        }
    }
}
