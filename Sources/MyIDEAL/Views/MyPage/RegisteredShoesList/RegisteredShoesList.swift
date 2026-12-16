import SwiftUI

@available(iOS 16.0, *)
struct RegisteredShoesList: View {
    var accountPromptProps: AccountPromptProps
    var isAuthenticated: Bool
    var isLoading: Bool
    var hasError: Bool
    var shoesList: [ItemOption]
    var addShoesButtonAction: () -> Void

    var body: some View {
        ZStack(alignment: .bottom) {
            SheetContent {
                VStack(spacing: 0) {
                    VStack(spacing: .no3) {
                        Text("登録シューズ一覧")
                            .style(.headingM)
                            .foregroundStyle(.semantic.text.primary)

                        if !isAuthenticated {
                            AccountPrompt(accountPromptProps)
                        }
                    }.padding(.vertical, .no3)

                    if isLoading {
                        LoadingAnimation()
                    } else if hasError {
                        ErrorMessage(py: .l)
                    } else if shoesList.isEmpty {
                        VStack(spacing: .no4) {
                            Image(decorative: "noShoe", bundle: .assets)
                                .resizable().scaledToFit()
                                .frame(height: 36)

                            Text("登録しているシューズは\nありません")
                                .style(.spanMBold)
                                .foregroundStyle(.semantic.text.primary)
                                .multilineTextAlignment(.center)
                        }
                        .padding(.vertical, .no10)
                    } else {
                        VStack(spacing: .no1) {
                            ForEach(shoesList) { item in
                                RegisteredShoesItem(imageUrl: item.imageUrl,
                                                    brandName: item.brandName,
                                                    title: item.title,
                                                    sizeName: item.sizeName,
                                                    heelHeightCategory: item.heelHeightCategory,
                                                    deleteButtonAction: item.deleteButtonAction)
                            }
                        }
                    }
                }.padding(.bottom, .no10)
            }

            AddShoesButton(action: addShoesButtonAction)
                .offset(y: -1 * .no4)
        }
    }
}

@available(iOS 16.0, *)
extension RegisteredShoesList {
    struct ItemOption: Identifiable {
        var id = UUID()
        var imageUrl: URL?
        var brandName: String
        var title: String
        var sizeName: String
        var heelHeightCategory: String?
        var deleteButtonAction: () -> Void
    }
}

@available(iOS 16.0, *)
private func previewShoesList() -> [RegisteredShoesList.ItemOption] {
    [
        .init(
            imageUrl: nil,
            brandName: "アンイデアル(An ideal)",
            title: "【ミドル幅/5cmヒール】セミオーダーパンプス",
            sizeName: "ミドル幅(23.5)",
            heelHeightCategory: "4.5-7.5cm",
            deleteButtonAction: {}
        ),
        .init(
            imageUrl: nil,
            brandName: "ヴェリココ(velicoco)",
            title: "パンプス",
            sizeName: "23.5",
            heelHeightCategory: nil,
            deleteButtonAction: {}
        ),
        .init(
            imageUrl: nil,
            brandName: "ナイキ(NIKE)",
            title: "スニーカー",
            sizeName: "23.0",
            heelHeightCategory: nil,
            deleteButtonAction: {}
        ),
    ]
}

@available(iOS 16.0, *)
#Preview {
    RegisteredShoesList(
        accountPromptProps: .preview,
        isAuthenticated: false,
        isLoading: false,
        hasError: false,
        shoesList: previewShoesList(),
        addShoesButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Authenticated") {
    RegisteredShoesList(
        accountPromptProps: .preview,
        isAuthenticated: true,
        isLoading: false,
        hasError: false,
        shoesList: previewShoesList(),
        addShoesButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Loading") {
    RegisteredShoesList(
        accountPromptProps: .preview,
        isAuthenticated: false,
        isLoading: true,
        hasError: false,
        shoesList: previewShoesList(),
        addShoesButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("With Error") {
    RegisteredShoesList(
        accountPromptProps: .preview,
        isAuthenticated: false,
        isLoading: false,
        hasError: true,
        shoesList: previewShoesList(),
        addShoesButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Without Shoes") {
    RegisteredShoesList(
        accountPromptProps: .preview,
        isAuthenticated: false,
        isLoading: false,
        hasError: false,
        shoesList: [],
        addShoesButtonAction: {}
    )
}
