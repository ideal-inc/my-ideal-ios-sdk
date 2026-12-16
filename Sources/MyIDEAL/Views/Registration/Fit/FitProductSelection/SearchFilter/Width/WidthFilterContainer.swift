import SwiftUI

@available(iOS 16.0, *)
struct WidthFilterContainer: View {
    @EnvironmentObject private var searchFilterSheet: SearchFilterSheet
    @ObservedObject var form: SearchFilterForm
    var isLoading: Bool
    var resultCount: Int?

    var body: some View {
        WidthFilter(
            form: form,
            isLoading: isLoading,
            resultCount: resultCount,
            clearButtonAction: { form.widths = [] },
            searchButtonAction: searchFilterSheet.back
        )
    }
}
