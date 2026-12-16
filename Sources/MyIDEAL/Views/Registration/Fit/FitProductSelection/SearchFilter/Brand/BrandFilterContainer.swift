import SwiftUI

@available(iOS 16.0, *)
struct BrandFilterContainer: View {
    @EnvironmentObject private var errorHandler: ErrorHandler
    @EnvironmentObject private var searchFilterSheet: SearchFilterSheet
    @State private var searchKeyword: String = ""
    @State private var isSearching: Bool = true
    @State private var originalBrands: [Brand] = []
    @State private var brands: [BrandFilter.ItemOption] = []
    @ObservedObject var form: SearchFilterForm
    var isLoading: Bool
    var resultCount: Int?
    var brand: any BrandProtocol.Type = Brand.self

    var body: some View {
        BrandFilter(
            form: form,
            searchKeyword: $searchKeyword,
            isSearching: isSearching,
            isLoading: isLoading,
            hasError: errorHandler.hasError,
            brands: brands,
            resultCount: resultCount,
            clearButtonAction: { form.brandNames = [] },
            searchButtonAction: searchFilterSheet.back
        )
        .task(id: searchKeyword) {
            do {
                isSearching = true
                defer {
                    isSearching = false
                }

                if originalBrands.isEmpty {
                    originalBrands = try await brand.getList(limit: nil, sampleOnly: false, category: nil).brands
                }

                let filtered = if searchKeyword.isEmpty {
                    originalBrands
                } else {
                    originalBrands.filter {
                        $0.brandName.lowercased().contains(searchKeyword.lowercased())
                    }
                }

                brands = filtered
                    .map { .init(name: $0.brandName, enName: $0.nameEn, jpName: $0.nameJp) }
                    .sorted { $0.enName.lowercased() < $1.enName.lowercased() }
            } catch {
                errorHandler.handle(error)
            }
        }
    }
}
