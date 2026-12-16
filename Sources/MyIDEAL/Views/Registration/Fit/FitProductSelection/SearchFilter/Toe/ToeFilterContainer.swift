import SwiftUI

@available(iOS 16.0, *)
struct ToeFilterContainer: View {
    @EnvironmentObject private var searchFilterSheet: SearchFilterSheet
    @ObservedObject var form: SearchFilterForm
    var isLoading: Bool
    var resultCount: Int?

    var body: some View {
        ToeFilter(
            form: form,
            isLoading: isLoading,
            resultCount: resultCount,
            clearButtonAction: { form.toeCategories = [] },
            searchButtonAction: searchFilterSheet.back
        )
    }
}
