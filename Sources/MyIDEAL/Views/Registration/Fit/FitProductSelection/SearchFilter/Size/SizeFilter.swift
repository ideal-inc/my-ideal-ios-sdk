import SwiftUI

@available(iOS 16.0, *)
struct SizeFilter: View {
    @ObservedObject var form: SearchFilterForm
    var isLoading: Bool
    var resultCount: Int?
    var clearButtonAction: () -> Void
    var searchButtonAction: () -> Void

    var body: some View {
        SheetContent {
            VStack(spacing: 0) {
                ForEach(SearchFilterForm.Size.allCases, id: \.self) { size in
                    let isChecked = form.sizes.contains(size)
                    SelectableList(
                        text: size.label,
                        isChecked: isChecked,
                        action: {
                            if isChecked {
                                form.sizes.remove(size)
                            } else {
                                form.sizes.insert(size)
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
    SizeFilter(
        form: SearchFilterForm(sizes: [.no23p5, .no24p0]),
        isLoading: false,
        resultCount: 50,
        clearButtonAction: {},
        searchButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Loading") {
    SizeFilter(
        form: SearchFilterForm(sizes: [.no23p5, .no24p0]),
        isLoading: true,
        resultCount: 50,
        clearButtonAction: {},
        searchButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Without Result") {
    SizeFilter(
        form: SearchFilterForm(sizes: [.no23p5, .no24p0]),
        isLoading: false,
        resultCount: 0,
        clearButtonAction: {},
        searchButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Without Result Count") {
    SizeFilter(
        form: SearchFilterForm(sizes: [.no23p5, .no24p0]),
        isLoading: false,
        resultCount: nil,
        clearButtonAction: {},
        searchButtonAction: {}
    )
}
