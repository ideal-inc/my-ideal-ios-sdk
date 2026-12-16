import SwiftUI

@available(iOS 16.0, *)
struct SearchFilterFooter: View {
    var mode: Mode
    var isLoading: Bool
    var resultCount: Int?
    var clearButtonAction: () -> Void
    var searchButtonAction: () -> Void

    var body: some View {
        PageFooter(left: {
            Button(action: clearButtonAction, label: {
                Text("全てクリア")
                    .style(.buttonM)
                    .foregroundStyle(.semantic.text.primary)
            })
        }, right: {
            SquareButton(action: searchButtonAction, label: {
                HStack(spacing: 0) {
                    Text(mode == .search ? "この条件で絞り込む" : "決定する")
                        .style(.buttonM)

                    Text(resultCount == nil ? " -件" : " \(resultCount!)件")
                        .style(.spanSRegular)
                }
            })
            .disabled(isLoading || resultCount == nil || resultCount == 0)
        })
    }
}

@available(iOS 16.0, *)
extension SearchFilterFooter {
    enum Mode {
        case search, submit
    }
}

@available(iOS 16.0, *)
#Preview {
    SearchFilterFooter(
        mode: .search,
        isLoading: false,
        resultCount: 100,
        clearButtonAction: {},
        searchButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("With Submit") {
    SearchFilterFooter(
        mode: .submit,
        isLoading: false,
        resultCount: 100,
        clearButtonAction: {},
        searchButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Loading") {
    SearchFilterFooter(
        mode: .search,
        isLoading: true,
        resultCount: 100,
        clearButtonAction: {},
        searchButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Without Result") {
    SearchFilterFooter(
        mode: .search,
        isLoading: false,
        resultCount: 0,
        clearButtonAction: {},
        searchButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Without Result Count") {
    SearchFilterFooter(
        mode: .search,
        isLoading: false,
        resultCount: nil,
        clearButtonAction: {},
        searchButtonAction: {}
    )
}
