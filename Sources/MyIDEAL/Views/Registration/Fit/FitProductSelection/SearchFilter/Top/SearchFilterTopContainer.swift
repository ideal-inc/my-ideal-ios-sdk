import SwiftUI

@available(iOS 16.0, *)
struct SearchFilterTopContainer: View {
    @EnvironmentObject private var searchFilterSheet: SearchFilterSheet
    @ObservedObject var form: SearchFilterForm
    var isLoading: Bool
    var resultCount: Int?
    var isAnIdeal: Bool

    var body: some View {
        SearchFilterTop(
            form: form,
            isLoading: isLoading,
            resultCount: resultCount,
            isAnIdeal: isAnIdeal,
            filterListAction: searchFilterSheet.navigate,
            clearButtonAction: {
                if form.brandNames.count == 1, form.brandNames.first == "アンイデアル(An ideal)" {
                    let preservedBrandNames = form.brandNames
                    form.clear()
                    form.brandNames = preservedBrandNames
                } else {
                    form.clear()
                }
            },
            searchButtonAction: searchFilterSheet.close
        )
    }
}
