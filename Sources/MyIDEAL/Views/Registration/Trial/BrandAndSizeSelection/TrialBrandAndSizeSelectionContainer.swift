import SwiftUI

@available(iOS 16.0, *)
struct TrialBrandAndSizeSelectionContainer: View {
    @EnvironmentObject private var errorHandler: ErrorHandler
    @EnvironmentObject private var registrationSheet: RegistrationSheet
    @ObservedObject var form: TrialForm
    @State private var isLoading: Bool = false
    @State private var loadingCount: Int = 0 {
        didSet {
            isLoading = loadingCount > 0
        }
    }

    @State private var brandOptions: [SelectInput<String>.Option] = []
    @State private var sizeOptions: [SelectInput<String>.Option] = []
    private static let limit = 100 // NOTE: ブランドもサイズも高々100件を前提としている。
    var brand: any BrandProtocol.Type = Brand.self
    var elasticsearch: any ElasticsearchProtocol.Type = Elasticsearch.self
    var registeredShoes: any RegisteredShoesProtocol.Type = RegisteredShoes.self
    var auth: any AuthProtocol = Auth.shared

    var body: some View {
        TrialBrandAndSizeSelection(
            form: form,
            isLoading: isLoading,
            hasError: errorHandler.hasError,
            brandOptions: brandOptions,
            sizeOptions: sizeOptions,
            brandInputAction: {
                Task {
                    do {
                        guard let brand = form.brand else {
                            throw CommonError.unexpectedCondition("form.brand が nil です。")
                        }
                        guard let category = form.category else {
                            throw CommonError.unexpectedCondition("form.category が nil です。")
                        }

                        loadingCount += 1
                        defer {
                            loadingCount -= 1
                        }

                        try await updateSizeOptions(brand: brand, category: category.query)

                        // NOTE: サイズの選択肢に 23.5 が含まれている場合はそれを、
                        // 含まれていない場合は nil を form.size にセットする。
                        let option = sizeOptions.first(where: { option in option.label == "23.5" })
                        form.size = option?.value
                    } catch {
                        errorHandler.handle(error)
                    }
                }
            },
            backButtonAction: { registrationSheet.back() },
            registrationButtonAction: {
                Task {
                    do {
                        loadingCount += 1
                        defer {
                            loadingCount -= 1
                        }

                        guard let variantId = form.size else {
                            throw CommonError.unexpectedCondition("form.size が nil です。")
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
                guard let category = form.category else {
                    throw CommonError.unexpectedCondition("form.category が nil です。")
                }

                loadingCount += 1
                defer {
                    loadingCount -= 1
                }

                let brands = try await brand.getList(
                    limit: Self.limit,
                    sampleOnly: true,
                    category: category.query
                )
                brandOptions = brands.brands.map { brand in
                    SelectInput.Option(label: brand.brandName, value: brand.brandName)
                }
            } catch {
                errorHandler.handle(error)
            }
        }
        .task {
            do {
                guard let brand = form.brand else {
                    return
                }
                guard let category = form.category else {
                    throw CommonError.unexpectedCondition("form.category が nil です。")
                }

                loadingCount += 1
                defer {
                    loadingCount -= 1
                }

                try await updateSizeOptions(brand: brand, category: category.query)
            } catch {
                errorHandler.handle(error)
            }
        }
    }
}

@MainActor
@available(iOS 16.0, *)
extension TrialBrandAndSizeSelectionContainer {
    private func updateSizeOptions(brand: String, category: String) async throws {
        let sizes = try await elasticsearch.post(.init(
            query: .init(bool: .init(must: [
                .matchPhrase(.init(field: .productVendor, value: .string(brand))),
                .term(.init(field: .productIsSampleMyPumps, value: .bool(true))),
                .term(.init(field: .productType, value: .string(category))),
            ])),
            collapse: .init(field: .variantSizeTag),
            sort: [.field(.variantSizeTag, .asc), .score],
            size: Self.limit,
            _source: [.variantId, .variantSizeTag]
        ))
        sizeOptions = try sizes.hits.hits.map { hit in
            guard let label = hit._source.variantSizeTag, let value = hit._source.variantId else {
                throw CommonError.unexpectedCondition("hit._source に variantSizeTag または variantId が含まれていません。")
            }
            return .init(label: label, value: value)
        }
    }
}
