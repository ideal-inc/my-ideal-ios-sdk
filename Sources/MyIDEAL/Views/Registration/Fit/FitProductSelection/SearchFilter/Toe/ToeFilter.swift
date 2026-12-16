import SwiftUI

@available(iOS 16.0, *)
struct ToeFilter: View {
    @ObservedObject var form: SearchFilterForm
    var isLoading: Bool
    var resultCount: Int?
    var clearButtonAction: () -> Void
    var searchButtonAction: () -> Void

    var body: some View {
        SheetContent {
            VStack(spacing: 0) {
                ForEach(SearchFilterForm.ToeCategory.allCases,
                        id: \.self) { category in
                    let isChecked = form.toeCategories.contains(category)
                    SelectableListWithImage(
                        text: category.label,
                        isChecked: isChecked,
                        action: {
                            if isChecked {
                                form.toeCategories.remove(category)
                            } else {
                                form.toeCategories.insert(category)
                            }
                        },
                        content: {
                            Image(decorative: category.image, bundle: .assets)
                                .resizable().scaledToFit()
                                .frame(height: 48)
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
    ToeFilter(
        form: SearchFilterForm(toeCategories: [.pointed]),
        isLoading: false,
        resultCount: 50,
        clearButtonAction: {},
        searchButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Loading") {
    ToeFilter(
        form: SearchFilterForm(toeCategories: [.pointed]),
        isLoading: true,
        resultCount: 50,
        clearButtonAction: {},
        searchButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Without Result") {
    ToeFilter(
        form: SearchFilterForm(toeCategories: [.pointed]),
        isLoading: false,
        resultCount: 0,
        clearButtonAction: {},
        searchButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Without Result Count") {
    ToeFilter(
        form: SearchFilterForm(toeCategories: [.pointed]),
        isLoading: false,
        resultCount: nil,
        clearButtonAction: {},
        searchButtonAction: {}
    )
}
