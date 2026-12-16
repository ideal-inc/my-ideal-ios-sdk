import SwiftUI

@available(iOS 16.0, *)
struct HeelHeightFilter: View {
    @ObservedObject var form: SearchFilterForm
    var isLoading: Bool
    var resultCount: Int?
    var clearButtonAction: () -> Void
    var searchButtonAction: () -> Void

    var body: some View {
        SheetContent {
            VStack(spacing: 0) {
                ForEach(SearchFilterForm.HeelHeightCategory.allCases,
                        id: \.self) { category in
                    let isChecked = form.heelHeightCategories.contains(category)
                    SelectableList(
                        text: category.label,
                        isChecked: isChecked,
                        action: {
                            if isChecked {
                                form.heelHeightCategories.remove(category)
                            } else {
                                form.heelHeightCategories.insert(category)
                            }
                        }
                    )
                }
            }
        }

        SearchFilterFooter(
            mode: .submit,
            isLoading: isLoading,
            resultCount: resultCount,
            clearButtonAction: clearButtonAction,
            searchButtonAction: searchButtonAction
        )
    }
}

@available(iOS 16.0, *)
#Preview {
    HeelHeightFilter(
        form: SearchFilterForm(heelHeightCategories: [.short, .slightlyShort]),
        isLoading: false,
        resultCount: 50,
        clearButtonAction: {},
        searchButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Loading") {
    HeelHeightFilter(
        form: SearchFilterForm(heelHeightCategories: [.short, .slightlyShort]),
        isLoading: true,
        resultCount: 50,
        clearButtonAction: {},
        searchButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Without Result") {
    HeelHeightFilter(
        form: SearchFilterForm(heelHeightCategories: [.short, .slightlyShort]),
        isLoading: false,
        resultCount: 0,
        clearButtonAction: {},
        searchButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Without Result Count") {
    HeelHeightFilter(
        form: SearchFilterForm(heelHeightCategories: [.short, .slightlyShort]),
        isLoading: false,
        resultCount: nil,
        clearButtonAction: {},
        searchButtonAction: {}
    )
}
