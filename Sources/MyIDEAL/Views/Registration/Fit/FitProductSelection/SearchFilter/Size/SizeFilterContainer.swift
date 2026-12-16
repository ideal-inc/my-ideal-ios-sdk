import SwiftUI

@available(iOS 16.0, *)
struct SizeFilterContainer: View {
    @EnvironmentObject private var searchFilterSheet: SearchFilterSheet
    @ObservedObject var form: SearchFilterForm
    var isLoading: Bool
    var resultCount: Int?

    var body: some View {
        SizeFilter(
            form: form,
            isLoading: isLoading,
            resultCount: resultCount,
            clearButtonAction: { form.sizes = [] },
            searchButtonAction: searchFilterSheet.back
        )
    }
}
