import SwiftUI

@available(iOS 16.0, *)
struct CategoryFilter: View {
    @ObservedObject var form: SearchFilterForm
    var isLoading: Bool
    var resultCount: Int?
    var clearButtonAction: () -> Void
    var searchButtonAction: () -> Void

    var body: some View {
        SheetContent {
            VStack(spacing: 0) {
                ForEach(SearchFilterForm.Category.allCases,
                        id: \.self) { category in
                    let isChecked = form.categories.contains(category)
                    SelectableList(
                        text: category.label,
                        isChecked: isChecked,
                        action: {
                            if isChecked {
                                form.categories.remove(category)
                            } else {
                                form.categories.insert(category)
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
    CategoryFilter(
        form: SearchFilterForm(categories: [.pump]),
        isLoading: false,
        resultCount: 50,
        clearButtonAction: {},
        searchButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Loading") {
    CategoryFilter(
        form: SearchFilterForm(categories: [.pump]),
        isLoading: true,
        resultCount: 50,
        clearButtonAction: {},
        searchButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Without Result") {
    CategoryFilter(
        form: SearchFilterForm(categories: [.pump]),
        isLoading: false,
        resultCount: 0,
        clearButtonAction: {},
        searchButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Without Result Count") {
    CategoryFilter(
        form: SearchFilterForm(categories: [.pump]),
        isLoading: false,
        resultCount: nil,
        clearButtonAction: {},
        searchButtonAction: {}
    )
}
