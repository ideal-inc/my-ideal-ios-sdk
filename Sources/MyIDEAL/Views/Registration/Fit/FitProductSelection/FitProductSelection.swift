import SwiftUI

@available(iOS 16.0, *)
struct FitProductSelection: View {
    var isLoading: Bool
    var hasError: Bool
    var items: [ItemOption]
    var resultCount: Int?
    var productItemAction: (_ productId: String, _ color: String) -> Void
    var filterButtonAction: () -> Void
    var backButtonAction: () -> Void
    var onScrollEnd: () async -> Void

    var body: some View {
        SheetContent {
            Text("登録する商品を選択してください")
                .style(.headingM)
                .foregroundStyle(.semantic.text.primary)
                .padding(.vertical, .no3)

            if isLoading {
                LoadingAnimation()
            } else if hasError {
                ErrorMessage(py: .l)
            } else {
                VStack(spacing: .no2) {
                    HStack(spacing: 0) {
                        Text("\(resultCount ?? 0)商品")
                            .style(.spanSRegular)
                            .foregroundStyle(.semantic.text.lighten)

                        Spacer(minLength: 0)

                        Button(action: filterButtonAction) {
                            HStack(spacing: 2) {
                                Image(decorative: "filterAltFill", bundle: .assets)
                                    .resizable().scaledToFit()
                                    .frame(height: 24)

                                Text("絞り込み")
                                    .style(.buttonS)
                                    .foregroundStyle(.semantic.text.primary)
                            }
                        }
                    }
                    .padding(.horizontal, .no2)

                    if items.isEmpty {
                        VStack(spacing: .no4) {
                            Image(decorative: "noShoe", bundle: .assets)
                                .resizable().scaledToFit()
                                .frame(height: 36)

                            Text("登録できるシューズは\nありません")
                                .style(.spanMBold)
                                .foregroundStyle(.semantic.text.primary)
                                .multilineTextAlignment(.center)
                        }
                        .padding(.vertical, .no10)
                    } else {
                        LazyVGrid(
                            columns: Array(
                                repeating: GridItem(.flexible(minimum: 1, maximum: 125), spacing: 0),
                                count: 3
                            ),
                            spacing: .no1
                        ) {
                            Section(content: {
                                ForEach(items) { product in
                                    ProductItem(
                                        imageUrl: product.imageUrl,
                                        brandName: product.brandName,
                                        title: product.title,
                                        heelHeightCategory: product.heelHeightCategory,
                                        action: { productItemAction(product.productId, product.color) }
                                    )
                                }
                            }, footer: {
                                let isFetchedAllData = (resultCount ?? Int.max) <= items.count
                                if !isFetchedAllData {
                                    LoadingAnimation().task { await onScrollEnd() }
                                }
                            })
                        }
                    }
                }
            }
        }

        PageFooter(left: {
            Button(action: backButtonAction, label: {
                Text("戻る")
                    .style(.buttonM)
                    .foregroundStyle(.semantic.text.primary)
            })
        }, right: {
            EmptyView()
        })
    }
}

@available(iOS 16.0, *)
extension FitProductSelection {
    struct ItemOption: Identifiable {
        var id = UUID()
        var color: String
        var productId: String
        var imageUrl: URL?
        var brandName: String
        var title: String
        var heelHeightCategory: String?
    }
}

@available(iOS 16.0, *)
private let fitProductSelectionPreviewItems: [FitProductSelection.ItemOption] = (0 ..< 6).map { index in
    .init(
        color: "black",
        productId: "product_\(index)",
        imageUrl: nil,
        brandName: "An ideal",
        title: "ポインテッドトゥセミオーダーパンプス",
        heelHeightCategory: "4.5~7.5cm"
    )
}

@available(iOS 16.0, *)
#Preview {
    FitProductSelection(
        isLoading: false,
        hasError: false,
        items: Array(fitProductSelectionPreviewItems.prefix(3)),
        resultCount: 100,
        productItemAction: { _, _ in },
        filterButtonAction: {},
        backButtonAction: {},
        onScrollEnd: {}
    )
}

@available(iOS 16.0, *)
#Preview("Fetched All Data") {
    FitProductSelection(
        isLoading: false,
        hasError: false,
        items: fitProductSelectionPreviewItems,
        resultCount: fitProductSelectionPreviewItems.count,
        productItemAction: { _, _ in },
        filterButtonAction: {},
        backButtonAction: {},
        onScrollEnd: {}
    )
}

@available(iOS 16.0, *)
#Preview("Loading") {
    FitProductSelection(
        isLoading: true,
        hasError: false,
        items: fitProductSelectionPreviewItems,
        resultCount: nil,
        productItemAction: { _, _ in },
        filterButtonAction: {},
        backButtonAction: {},
        onScrollEnd: {}
    )
}

@available(iOS 16.0, *)
#Preview("With Error") {
    FitProductSelection(
        isLoading: false,
        hasError: true,
        items: fitProductSelectionPreviewItems,
        resultCount: nil,
        productItemAction: { _, _ in },
        filterButtonAction: {},
        backButtonAction: {},
        onScrollEnd: {}
    )
}

@available(iOS 16.0, *)
#Preview("Without Items") {
    FitProductSelection(
        isLoading: false,
        hasError: false,
        items: [],
        resultCount: 0,
        productItemAction: { _, _ in },
        filterButtonAction: {},
        backButtonAction: {},
        onScrollEnd: {}
    )
}
