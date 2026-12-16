import SwiftUI

@available(iOS 16.0, *)
struct SearchFilterTop: View {
    @ObservedObject var form: SearchFilterForm
    var isLoading: Bool
    var resultCount: Int?
    var isAnIdeal: Bool
    var filterListAction: (SearchFilterSheet.Path) -> Void
    var clearButtonAction: () -> Void
    var searchButtonAction: () -> Void

    var body: some View {
        SheetContent {
            VStack(spacing: .no3) {
                VStack(alignment: .leading, spacing: .no3) {
                    Text("キーワード")
                        .style(.headingM)
                        .foregroundStyle(.semantic.text.primary)

                    TextInput(placeholder: "キーワード", text: $form.keyword)
                }
                .padding(.horizontal, .no2)

                VStack(alignment: .leading, spacing: .no2) {
                    Text("基本情報")
                        .style(.headingM)
                        .foregroundStyle(.semantic.text.primary)
                        .padding(.horizontal, .no2)

                    VStack(spacing: 0) {
                        if isAnIdeal {
                            FilterList(
                                title: "幅",
                                texts: form.widths.map(\.label),
                                action: { filterListAction(.width) }
                            )
                            FilterList(
                                title: "サイズ",
                                texts: form.sizes.map(\.label),
                                action: { filterListAction(.size) }
                            )
                            FilterList(
                                title: "ヒールの高さ",
                                texts: form.heelHeightCategories.map(\.label),
                                action: { filterListAction(.heel) }
                            )
                            FilterList(
                                title: "カラー",
                                texts: form.colors.map(\.label),
                                action: { filterListAction(.color) }
                            )
                            FilterList(
                                title: "つま先",
                                texts: form.toeCategories.map(\.label),
                                action: { filterListAction(.toe) }
                            )
                        } else {
                            FilterList(title: "性別", texts: form.sexes.map(\.label), action: { filterListAction(.sex) })
                            FilterList(
                                title: "サイズ",
                                texts: form.sizes.map(\.label),
                                action: { filterListAction(.size) }
                            )
                            FilterList(
                                title: "カテゴリ",
                                texts: form.categories.map(\.label),
                                action: { filterListAction(.category) }
                            )
                            FilterList(
                                title: "ブランド",
                                texts: Array(form.brandNames),
                                action: { filterListAction(.brand) }
                            )
                            FilterList(
                                title: "ヒールの高さ",
                                texts: form.heelHeightCategories.map(\.label),
                                action: { filterListAction(.heel) }
                            )
                            FilterList(
                                title: "カラー",
                                texts: form.colors.map(\.label),
                                action: { filterListAction(.color) }
                            )
                            FilterList(
                                title: "つま先",
                                texts: form.toeCategories.map(\.label),
                                action: { filterListAction(.toe) }
                            )
                        }
                    }
                }
            }
            .padding(.vertical, .no2)
        }

        SearchFilterFooter(
            mode: .search,
            isLoading: isLoading,
            resultCount: resultCount,
            clearButtonAction: clearButtonAction,
            searchButtonAction: searchButtonAction
        )
    }
}

@available(iOS 16.0, *)
private func searchFilterTopCompletedForm() -> SearchFilterForm {
    SearchFilterForm(
        keyword: "春夏",
        sexes: [.women],
        sizes: [.no23p0, .no23p5],
        categories: [.pump, .loafer, .sneaker, .boot, .bootee],
        brandNames: ["オリエンタルトラフィック(ORiental TRaffic)"],
        heelHeightCategories: [.short, .slightlyShort],
        colors: [.black],
        toeCategories: [.round],
        widths: [.middle]
    )
}

@available(iOS 16.0, *)
#Preview {
    SearchFilterTop(
        form: SearchFilterForm(),
        isLoading: false,
        resultCount: 100,
        isAnIdeal: false,
        filterListAction: { _ in },
        clearButtonAction: {},
        searchButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("With Completed Form") {
    SearchFilterTop(
        form: searchFilterTopCompletedForm(),
        isLoading: false,
        resultCount: 100,
        isAnIdeal: false,
        filterListAction: { _ in },
        clearButtonAction: {},
        searchButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("AnIdeal") {
    SearchFilterTop(
        form: SearchFilterForm(),
        isLoading: false,
        resultCount: 100,
        isAnIdeal: true,
        filterListAction: { _ in },
        clearButtonAction: {},
        searchButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("AnIdeal With Completed Form") {
    SearchFilterTop(
        form: searchFilterTopCompletedForm(),
        isLoading: false,
        resultCount: 100,
        isAnIdeal: true,
        filterListAction: { _ in },
        clearButtonAction: {},
        searchButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Loading") {
    SearchFilterTop(
        form: SearchFilterForm(),
        isLoading: true,
        resultCount: 100,
        isAnIdeal: false,
        filterListAction: { _ in },
        clearButtonAction: {},
        searchButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Without Result Count") {
    SearchFilterTop(
        form: SearchFilterForm(),
        isLoading: true,
        resultCount: nil,
        isAnIdeal: false,
        filterListAction: { _ in },
        clearButtonAction: {},
        searchButtonAction: {}
    )
}
