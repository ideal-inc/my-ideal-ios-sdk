import SwiftUI

@available(iOS 16.0, *)
struct CategoryFilterContainer: View {
    @EnvironmentObject private var searchFilterSheet: SearchFilterSheet
    @ObservedObject var form: SearchFilterForm
    var isLoading: Bool
    var resultCount: Int?

    var body: some View {
        CategoryFilter(
            form: form,
            isLoading: isLoading,
            resultCount: resultCount,
            clearButtonAction: { form.categories = [] },
            searchButtonAction: searchFilterSheet.back
        )
    }
}
