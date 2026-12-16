import SwiftUI

@available(iOS 16.0, *)
extension FitBrandSelectionContainer {
    static func filterAndSortBrands(_ brands: [Brand], keyword: String) -> [Brand] {
        let filtered = keyword.isEmpty ? brands : brands.filter {
            $0.brandName.lowercased().contains(keyword.lowercased())
        }
        return filtered.sorted { $0.nameEn.lowercased() < $1.nameEn.lowercased() }
    }
}

@available(iOS 16.0, *)
struct FitBrandSelectionContainer: View {
    @EnvironmentObject private var errorHandler: ErrorHandler
    @EnvironmentObject private var registrationSheet: RegistrationSheet
    @ObservedObject var form: FitForm
    @State private var searchKeyword: String = ""
    @State private var isLoading: Bool = false
    @State private var originalBrands: [Brand] = []
    @State private var brands: [FitBrandSelection.ItemOption] = []
    var brand: any BrandProtocol.Type = Brand.self

    var body: some View {
        FitBrandSelection(
            searchKeyword: $searchKeyword,
            isLoading: isLoading,
            hasError: errorHandler.hasError,
            brands: brands,
            backButtonAction: registrationSheet.back
        )
        .task(id: searchKeyword) {
            do {
                isLoading = true
                defer {
                    isLoading = false
                }

                guard let category = form.category else {
                    throw CommonError.unexpectedCondition("form.category が nil です。")
                }

                if originalBrands.isEmpty {
                    originalBrands = try await brand.getList(limit: nil, sampleOnly: false, category: category.query)
                        .brands
                }

                brands = FitBrandSelectionContainer.filterAndSortBrands(originalBrands, keyword: searchKeyword)
                    .map { brand in
                        .init(enName: brand.nameEn, jpName: brand.nameJp, action: {
                            form.brand = .init(displayName: brand.brandName, brandNames: [brand.brandName])
                            registrationSheet.navigate(to: .fit(.sizeSelection))
                        })
                    }
            } catch {
                errorHandler.handle(error)
            }
        }
    }
}
