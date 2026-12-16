import SwiftUI

@available(iOS 16.0, *)
struct WidthFilter: View {
    @ObservedObject var form: SearchFilterForm
    var isLoading: Bool
    var resultCount: Int?
    var clearButtonAction: () -> Void
    var searchButtonAction: () -> Void

    var body: some View {
        SheetContent {
            VStack(spacing: 0) {
                ForEach(SearchFilterForm.Width.allCases, id: \.self) { width in
                    let isChecked = form.widths.contains(width)
                    SelectableList(
                        text: width.label,
                        isChecked: isChecked,
                        action: {
                            if isChecked {
                                form.widths.remove(width)
                            } else {
                                form.widths.insert(width)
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
    WidthFilter(
        form: SearchFilterForm(widths: [.middle]),
        isLoading: false,
        resultCount: 50,
        clearButtonAction: {},
        searchButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Loading") {
    WidthFilter(
        form: SearchFilterForm(widths: [.middle]),
        isLoading: true,
        resultCount: 50,
        clearButtonAction: {},
        searchButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Without Result") {
    WidthFilter(
        form: SearchFilterForm(widths: [.middle]),
        isLoading: false,
        resultCount: 0,
        clearButtonAction: {},
        searchButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Without Result Count") {
    WidthFilter(
        form: SearchFilterForm(widths: [.middle]),
        isLoading: false,
        resultCount: nil,
        clearButtonAction: {},
        searchButtonAction: {}
    )
}
