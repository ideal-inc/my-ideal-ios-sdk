import SwiftUI

@available(iOS 16.0, *)
struct ColorFilterContainer: View {
    @EnvironmentObject private var searchFilterSheet: SearchFilterSheet
    @ObservedObject var form: SearchFilterForm
    var isLoading: Bool
    var resultCount: Int?

    var body: some View {
        ColorFilter(
            form: form,
            isLoading: isLoading,
            resultCount: resultCount,
            clearButtonAction: { form.colors = [] },
            searchButtonAction: searchFilterSheet.back
        )
    }
}
