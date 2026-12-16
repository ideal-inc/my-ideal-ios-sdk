import SwiftUI

@available(iOS 16.0, *)
struct SexFilterContainer: View {
    @EnvironmentObject private var searchFilterSheet: SearchFilterSheet
    @ObservedObject var form: SearchFilterForm
    var isLoading: Bool
    var resultCount: Int?

    var body: some View {
        SexFilter(
            form: form,
            isLoading: isLoading,
            resultCount: resultCount,
            clearButtonAction: { form.sexes = [] },
            searchButtonAction: searchFilterSheet.back
        )
    }
}
