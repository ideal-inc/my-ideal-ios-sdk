import SwiftUI

@available(iOS 16.0, *)
struct FitConfirmationContainer: View {
    @EnvironmentObject private var errorHandler: ErrorHandler
    @EnvironmentObject private var registrationSheet: RegistrationSheet
    @ObservedObject var searchFilterForm: SearchFilterForm
    @State private var isLoading: Bool = false
    @State private var variantId: String?
    @State private var option: Option?
    var productId: String
    var color: String
    var elasticsearch: any ElasticsearchProtocol.Type = Elasticsearch.self
    var registeredShoes: any RegisteredShoesProtocol.Type = RegisteredShoes.self
    var auth: any AuthProtocol = Auth.shared

    var body: some View {
        FitConfirmation(
            variantId: $variantId,
            isLoading: isLoading,
            hasError: errorHandler.hasError,
            imageUrl: option?.imageUrl,
            brandName: option?.brandName ?? "",
            title: option?.title ?? "",
            heelHeightCategory: option?.heelHeightCategory,
            width: option?.width,
            sizeOptions: option?.sizeOptions ?? [],
            backButtonAction: registrationSheet.back,
            registrationButtonAction: {
                Task {
                    do {
                        isLoading = true
                        defer {
                            isLoading = false
                        }

                        guard let variantId else {
                            throw CommonError.unexpectedCondition("variantId が nil です。")
                        }

                        try await registeredShoes.post(requestBody: .init(variantId: variantId), auth: auth)
                        registrationSheet.navigate(to: .completion)
                    } catch {
                        errorHandler.handle(error)
                    }
                }
            }
        )
        .task {
            do {
                isLoading = true
                defer {
                    isLoading = false
                }

                let limit = 100 // NOTE: サイズは高々100件を前提としている。
                let sizes = try await elasticsearch.post(.init(
                    query: .init(bool: .init(
                        must: [
                            .term(.init(field: .productId, value: .string(productId))),
                            .term(.init(field: .variantColor, value: .string(color))),
                            .queryString(.init(fields: [.productTags], query: "allow_mypumps")),
                        ],
                        mustNot: [
                            .exists(.productIsSampleMyPumps),
                            .term(.init(field: .variantSizeTag, value: .string(SearchFilterForm.Size.unsupported))),
                        ]
                    )),
                    collapse: .init(field: .variantSizeTag),
                    sort: [.field(.variantSizeTag, .asc), .score],
                    size: limit,
                    _source: [
                        .variantImageUrl,
                        .productVendor,
                        .productTitle,
                        .productType,
                        .productSex,
                        .productTags,
                        .variantSizeTag,
                        .variantId,
                    ]
                ))

                guard let source = sizes.hits.hits.first?._source else {
                    throw CommonError.unexpectedCondition("sizes.hits.hits.first が nil です。")
                }
                guard let brandName = source.productVendor, let title = source.productTitle else {
                    throw CommonError.unexpectedCondition("source.productVendor または source.productTitle が nil です。")
                }

                let heelHeightCategory: String? = try getHeelHeightCategory(source)
                let width: String? = try getWidth(source)
                option = try .init(
                    imageUrl: source.variantImageUrl == nil ? nil : URL(string: source.variantImageUrl!),
                    brandName: brandName,
                    title: title,
                    heelHeightCategory: heelHeightCategory,
                    width: width,
                    sizeOptions: sizes.hits.hits.map { hit in
                        guard let label = hit._source.variantSizeTag, let value = hit._source.variantId else {
                            throw CommonError
                                .unexpectedCondition("hit._source.variantsizeTag または hit._source.variantId が nil です。")
                        }
                        return .init(label: label, value: value)
                    }
                )
                variantId = getDefaultVariantId()
            } catch {
                errorHandler.handle(error)
            }
        }
    }
}

@available(iOS 16.0, *)
extension FitConfirmationContainer {
    struct Option {
        var imageUrl: URL?
        var brandName: String
        var title: String
        var heelHeightCategory: String?
        var width: String?
        var sizeOptions: [SelectInput<String>.Option]
    }

    /// searchFilterForm.sizes と一致する最も大きい option.sizeOptions の value を返す関数。
    /// option.sizeOptions が label の数値に対して昇順になっていることを前提としている。
    func getDefaultVariantId() -> String? {
        guard let options = option?.sizeOptions else {
            return nil
        }
        return FitConfirmationContainer.getDefaultVariantId(sizeOptions: options, sizes: searchFilterForm.sizes)
    }

    static func getDefaultVariantId(
        sizeOptions: [SelectInput<String>.Option],
        sizes: Set<FitForm.Size>
    ) -> String? {
        let labels = sizes.map(\.query)
        return sizeOptions.last(where: { labels.contains($0.label) })?.value
    }

    func getHeelHeightCategory(_ source: Elasticsearch.ResponseBody.Source) throws -> String? {
        let needsHeelHeight = source
            .productType == "パンプス" || (source.productType == "サンダル" && source.productSex == "women")
        guard needsHeelHeight else {
            return nil
        }

        let prefix = "heel:"
        let rawHeelHeightCategory: String? = if let tags = source.productTags,
                                                let heelTag = tags.first(where: { $0.starts(with: prefix) }) {
            heelTag.replacingOccurrences(of: prefix, with: "")
        } else {
            nil
        }

        return switch rawHeelHeightCategory {
        case "0-2.5cm": "~2.5cm"
        case "2.5cm-4.5cm": "2.5~4.5cm"
        case "4.5cm-7.5cm": "4.5~7.5cm"
        case "7.5cm-": "7.5cm~"
        case nil: nil
        default: throw CommonError.unexpectedCondition("rawHeelHeightCategory の値が想定外です。")
        }
    }

    func getWidth(_ source: Elasticsearch.ResponseBody.Source) throws -> String? {
        let prefix = "an_ideal_width:"
        let rawWidth: String? = if let tags = source.productTags,
                                   let widthTag = tags.first(where: { $0.starts(with: prefix) }) {
            widthTag.replacingOccurrences(of: prefix, with: "")
        } else {
            nil
        }

        return switch rawWidth {
        case "slim": "スリム幅"
        case "middle": "ミドル幅"
        case "wide": "ワイド幅"
        case nil: nil
        default: throw CommonError.unexpectedCondition("rawWidth の値が想定外です。")
        }
    }
}
