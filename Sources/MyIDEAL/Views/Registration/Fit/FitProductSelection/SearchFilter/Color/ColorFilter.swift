import SwiftUI

@available(iOS 16.0, *)
struct ColorFilter: View {
    @Namespace private var labelNamespace
    @ObservedObject var form: SearchFilterForm
    var isLoading: Bool
    var resultCount: Int?
    var clearButtonAction: () -> Void
    var searchButtonAction: () -> Void

    var body: some View {
        SheetContent {
            VStack(spacing: 0) {
                LazyVGrid(columns: Array(repeating: GridItem(.fixed(.no7), spacing: .no2), count: 5), spacing: .no2) {
                    ForEach(SearchFilterForm.Color.allCases, id: \.self) { color in
                        let isChecked = form.colors.contains(color)
                        VStack(spacing: .no0p5) {
                            ColorCircle(
                                color: color,
                                isChecked: isChecked,
                                action: {
                                    if isChecked {
                                        form.colors.remove(color)
                                    } else {
                                        form.colors.insert(color)
                                    }
                                }
                            )
                            .accessibilityLabeledPair(role: .content, id: color, in: labelNamespace)

                            Text(color.label)
                                .style(.spanXsRegular)
                                .foregroundStyle(.semantic.text.primary)
                                .accessibilityLabeledPair(role: .label, id: color, in: labelNamespace)
                        }
                    }
                }
                .padding(.vertical, .no2)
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
    ColorFilter(
        form: SearchFilterForm(colors: [.black, .gray]),
        isLoading: false,
        resultCount: 50,
        clearButtonAction: {},
        searchButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Loading") {
    ColorFilter(
        form: SearchFilterForm(colors: [.black, .gray]),
        isLoading: true,
        resultCount: 50,
        clearButtonAction: {},
        searchButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Without Result") {
    ColorFilter(
        form: SearchFilterForm(colors: [.black, .gray]),
        isLoading: false,
        resultCount: 0,
        clearButtonAction: {},
        searchButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Without Result Count") {
    ColorFilter(
        form: SearchFilterForm(colors: [.black, .gray]),
        isLoading: false,
        resultCount: nil,
        clearButtonAction: {},
        searchButtonAction: {}
    )
}
