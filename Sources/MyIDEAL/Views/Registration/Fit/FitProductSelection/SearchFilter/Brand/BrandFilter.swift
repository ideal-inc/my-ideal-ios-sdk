import SwiftUI

@available(iOS 16.0, *)
struct BrandFilter: View {
    @ObservedObject var form: SearchFilterForm
    @Binding var searchKeyword: String
    var isSearching: Bool
    var isLoading: Bool
    var hasError: Bool
    var brands: [ItemOption]
    var resultCount: Int?
    var clearButtonAction: () -> Void
    var searchButtonAction: () -> Void

    var body: some View {
        SheetContent {
            if isSearching {
                LoadingAnimation()
            } else if hasError {
                ErrorMessage(py: .l)
            } else {
                VStack(alignment: .leading, spacing: .no3) {
                    Text("\(brands.count)ブランド")
                        .style(.spanSRegular)
                        .foregroundStyle(.semantic.text.lighten)
                        .padding(.horizontal, .no2)

                    TextInput(placeholder: "ブランド名", text: $searchKeyword)
                        .padding(.horizontal, .no2)

                    VStack(spacing: 0) {
                        ForEach(brands) { brand in
                            let isChecked = form.brandNames.contains(brand.name)
                            SelectableListWithText(
                                title: brand.enName,
                                text: brand.jpName,
                                isChecked: isChecked,
                                action: {
                                    if isChecked {
                                        form.brandNames.remove(brand.name)
                                    } else {
                                        form.brandNames.insert(brand.name)
                                    }
                                }
                            )
                        }
                    }
                }
                .padding(.top, .no2)
            }
        }

        SearchFilterFooter(
            mode: .submit,
            isLoading: isLoading || isSearching,
            resultCount: resultCount,
            clearButtonAction: clearButtonAction,
            searchButtonAction: searchButtonAction
        )
    }
}

@available(iOS 16.0, *)
extension BrandFilter {
    struct ItemOption: Identifiable {
        var id = UUID()
        var name: String
        var enName: String
        var jpName: String
    }
}

@available(iOS 16.0, *)
private func brandFilterBrands() -> [BrandFilter.ItemOption] {
    [
        .init(name: "ブランド1(Brand1)", enName: "Brand1", jpName: "ブランド1"),
        .init(name: "ブランド2(Brand2)", enName: "Brand2", jpName: "ブランド2"),
        .init(name: "ブランド3(Brand3)", enName: "Brand3", jpName: "ブランド3"),
    ]
}

@available(iOS 16.0, *)
#Preview {
    BrandFilter(
        form: SearchFilterForm(brandNames: ["ブランド1(Brand1)"]),
        searchKeyword: .constant(""),
        isSearching: false,
        isLoading: false,
        hasError: false,
        brands: brandFilterBrands(),
        resultCount: 50,
        clearButtonAction: {},
        searchButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("With Search Keyword") {
    BrandFilter(
        form: SearchFilterForm(brandNames: ["ブランド1(Brand1)"]),
        searchKeyword: .constant("brand"),
        isSearching: false,
        isLoading: false,
        hasError: false,
        brands: brandFilterBrands(),
        resultCount: 50,
        clearButtonAction: {},
        searchButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Searching") {
    BrandFilter(
        form: SearchFilterForm(brandNames: ["ブランド1(Brand1)"]),
        searchKeyword: .constant(""),
        isSearching: true,
        isLoading: false,
        hasError: false,
        brands: brandFilterBrands(),
        resultCount: 50,
        clearButtonAction: {},
        searchButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Loading") {
    BrandFilter(
        form: SearchFilterForm(brandNames: ["ブランド1(Brand1)"]),
        searchKeyword: .constant(""),
        isSearching: false,
        isLoading: true,
        hasError: false,
        brands: brandFilterBrands(),
        resultCount: 50,
        clearButtonAction: {},
        searchButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("With Error") {
    BrandFilter(
        form: SearchFilterForm(brandNames: ["ブランド1(Brand1)"]),
        searchKeyword: .constant(""),
        isSearching: false,
        isLoading: false,
        hasError: true,
        brands: brandFilterBrands(),
        resultCount: 50,
        clearButtonAction: {},
        searchButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Without Result") {
    BrandFilter(
        form: SearchFilterForm(brandNames: ["ブランド1(Brand1)"]),
        searchKeyword: .constant(""),
        isSearching: false,
        isLoading: false,
        hasError: false,
        brands: brandFilterBrands(),
        resultCount: 0,
        clearButtonAction: {},
        searchButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Without Result Count") {
    BrandFilter(
        form: SearchFilterForm(brandNames: ["ブランド1(Brand1)"]),
        searchKeyword: .constant(""),
        isSearching: false,
        isLoading: false,
        hasError: false,
        brands: brandFilterBrands(),
        resultCount: nil,
        clearButtonAction: {},
        searchButtonAction: {}
    )
}
