import SwiftUI

@available(iOS 16.0, *)
struct FitCategorySelection: View {
    var isLoading: Bool
    var hasError: Bool
    var listItems: [ItemOption]
    var backButtonAction: () -> Void

    var body: some View {
        SheetContent {
            Text("登録する商品の\nカテゴリとブランドを教えてください")
                .style(.headingM)
                .foregroundStyle(.semantic.text.primary)
                .padding(.vertical, .no3)
                .multilineTextAlignment(.center)

            if isLoading {
                LoadingAnimation()
            } else if hasError {
                ErrorMessage(py: .l)
            } else {
                VStack(spacing: 0) {
                    ForEach(listItems) { item in
                        FitCategorySelectionList(
                            category: item.category,
                            chipOptions: item.chipOptions
                        )
                    }
                }
            }
        }

        PageFooter(left: {
            Button(action: backButtonAction) {
                Text("戻る")
                    .style(.buttonM)
                    .foregroundStyle(.semantic.text.primary)
            }
        }, right: {
            EmptyView()
        })
    }
}

@available(iOS 16.0, *)
extension FitCategorySelection {
    struct ItemOption: Identifiable {
        var id = UUID()
        var category: FitForm.Category
        var chipOptions: [FitCategorySelectionList.ChipOption]
    }
}

@available(iOS 16.0, *)
private let fitCategorySelectionPreviewListItems: [FitCategorySelection.ItemOption] = [
    .init(category: .pump, chipOptions: []),
    .init(category: .sandal, chipOptions: []),
    .init(category: .sneaker, chipOptions: []),
    .init(category: .loafer, chipOptions: []),
    .init(category: .formalShoe, chipOptions: []),
]

@available(iOS 16.0, *)
#Preview {
    FitCategorySelection(
        isLoading: false,
        hasError: false,
        listItems: fitCategorySelectionPreviewListItems,
        backButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Loading") {
    FitCategorySelection(
        isLoading: true,
        hasError: false,
        listItems: fitCategorySelectionPreviewListItems,
        backButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("With Error") {
    FitCategorySelection(
        isLoading: false,
        hasError: true,
        listItems: fitCategorySelectionPreviewListItems,
        backButtonAction: {}
    )
}
