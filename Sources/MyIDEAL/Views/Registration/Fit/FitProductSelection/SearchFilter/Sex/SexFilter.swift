import SwiftUI

@available(iOS 16.0, *)
struct SexFilter: View {
    @ObservedObject var form: SearchFilterForm
    var isLoading: Bool
    var resultCount: Int?
    var clearButtonAction: () -> Void
    var searchButtonAction: () -> Void

    var body: some View {
        SheetContent {
            VStack(spacing: 0) {
                ForEach(SearchFilterForm.Sex.allCases, id: \.self) { sex in
                    let isChecked = form.sexes.contains(sex)
                    SelectableList(
                        text: sex.label,
                        isChecked: isChecked,
                        action: {
                            if isChecked {
                                form.sexes.remove(sex)
                            } else {
                                form.sexes.insert(sex)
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
    SexFilter(
        form: SearchFilterForm(sexes: [.women]),
        isLoading: false,
        resultCount: 50,
        clearButtonAction: {},
        searchButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Loading") {
    SexFilter(
        form: SearchFilterForm(sexes: [.women]),
        isLoading: true,
        resultCount: 50,
        clearButtonAction: {},
        searchButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Without Result") {
    SexFilter(
        form: SearchFilterForm(sexes: [.women]),
        isLoading: false,
        resultCount: 0,
        clearButtonAction: {},
        searchButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Without Result Count") {
    SexFilter(
        form: SearchFilterForm(sexes: [.women]),
        isLoading: false,
        resultCount: nil,
        clearButtonAction: {},
        searchButtonAction: {}
    )
}
