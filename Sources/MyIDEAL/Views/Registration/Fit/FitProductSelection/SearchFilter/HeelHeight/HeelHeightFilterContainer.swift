import SwiftUI

@available(iOS 16.0, *)
struct HeelHeightFilterContainer: View {
    @EnvironmentObject private var searchFilterSheet: SearchFilterSheet
    @ObservedObject var form: SearchFilterForm
    var isLoading: Bool
    var resultCount: Int?

    var body: some View {
        HeelHeightFilter(
            form: form,
            isLoading: isLoading,
            resultCount: resultCount,
            clearButtonAction: { form.heelHeightCategories = [] },
            searchButtonAction: searchFilterSheet.back
        )
    }
}
