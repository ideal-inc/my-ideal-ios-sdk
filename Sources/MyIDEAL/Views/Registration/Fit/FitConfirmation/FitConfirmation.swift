import SwiftUI

@available(iOS 16.0, *)
struct FitConfirmation: View {
    @Namespace private var labelNamespace
    @Binding var variantId: String?
    var isLoading: Bool
    var hasError: Bool
    var imageUrl: URL?
    var brandName: String
    var title: String
    var heelHeightCategory: String?
    var width: String?
    var sizeOptions: [SelectInput<String>.Option]
    var backButtonAction: () -> Void
    var registrationButtonAction: () -> Void

    var body: some View {
        SheetContent {
            VStack(spacing: .no3) {
                Text("登録する商品を確認してください")
                    .style(.headingM)
                    .foregroundStyle(.semantic.text.primary)

                if isLoading {
                    LoadingAnimation()
                } else if hasError {
                    ErrorMessage(py: .l)
                } else {
                    VStack(spacing: .no2) {
                        HStack(spacing: .no2) {
                            if let imageUrl {
                                AsyncImage(url: imageUrl) { image in
                                    image
                                        .resizable().scaledToFit()
                                } placeholder: {
                                    ProgressView()
                                        .tint(.semantic.secondary.lighten)
                                }
                                .frame(width: 100, height: 100)
                                .accessibilityHidden(true)
                            } else {
                                Image(decorative: "defaultProductImage", bundle: .assets)
                                    .resizable().scaledToFit()
                                    .frame(width: 100, height: 100)
                            }

                            VStack(alignment: .leading, spacing: .no1) {
                                Text(brandName)
                                    .style(.spanMBold)
                                    .foregroundStyle(.semantic.text.primary)
                                    .lineLimit(1)

                                Text(title)
                                    .style(.spanMRegular)
                                    .foregroundStyle(.semantic.text.primary)
                            }
                        }

                        if let heelHeightCategory {
                            VStack(alignment: .leading, spacing: .no1) {
                                Text("ヒール高")
                                    .style(.spanMRegular)
                                    .foregroundStyle(.semantic.text.primary)

                                Text(heelHeightCategory)
                                    .style(.spanMBold)
                                    .foregroundStyle(.semantic.text.primary)
                                    .padding(.horizontal, .no3)
                                    .padding(.vertical, .no2)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .background(.semantic.background.lighten)
                            }
                        }

                        if let width {
                            VStack(alignment: .leading, spacing: .no1) {
                                Text("幅")
                                    .style(.spanMRegular)
                                    .foregroundStyle(.semantic.text.primary)

                                Text(width)
                                    .style(.spanMBold)
                                    .foregroundStyle(.semantic.text.primary)
                                    .padding(.horizontal, .no3)
                                    .padding(.vertical, .no2)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .background(.semantic.background.lighten)
                            }
                        }

                        VStack(alignment: .leading, spacing: .no1) {
                            Text("サイズ")
                                .style(.spanMRegular)
                                .foregroundStyle(.semantic.text.primary)
                                .accessibilityLabeledPair(role: .label, id: "size", in: labelNamespace)

                            SelectInput(options: sizeOptions, value: $variantId)
                                .accessibilityLabeledPair(role: .content, id: "size", in: labelNamespace)
                        }
                    }
                    .padding(.vertical, .no2)
                    .frame(width: .contentInner)
                }
            }
            .padding(.top, .no3)
        }

        PageFooter(left: {
            Button(action: backButtonAction, label: {
                Text("戻る")
                    .style(.buttonM)
                    .foregroundStyle(.semantic.text.primary)
            })
        }, right: {
            SquareButton(text: "登録する", action: registrationButtonAction)
                .disabled(isLoading || variantId == nil)
        })
    }
}

@available(iOS 16.0, *)
#Preview {
    FitConfirmation(
        variantId: .constant("variant"),
        isLoading: false,
        hasError: false,
        imageUrl: nil,
        brandName: "アディダス オリジナルス(adidas originals)",
        title: "adidas Originals/アディダスオリジナルス/STAN SMITH/スタンスミス",
        heelHeightCategory: nil,
        width: nil,
        sizeOptions: [
            .init(label: "24.0", value: "variant"),
        ],
        backButtonAction: {},
        registrationButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("With Heel Height Category") {
    FitConfirmation(
        variantId: .constant("variant"),
        isLoading: false,
        hasError: false,
        imageUrl: nil,
        brandName: "ヴェリココ(velikoko)",
        title: "ゆったり幅もある2wayパンプス(3.0cmヒール)[19.5~27cm]ラクチンきれいシューズ",
        heelHeightCategory: "2.5~4.5cm",
        width: nil,
        sizeOptions: [
            .init(label: "24.0", value: "variant"),
        ],
        backButtonAction: {},
        registrationButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("With AnIdeal") {
    FitConfirmation(
        variantId: .constant("variant"),
        isLoading: false,
        hasError: false,
        imageUrl: nil,
        brandName: "アンイデアル(An ideal)",
        title: "【ミドル幅/5cmヒール】セミオーダーパンプス",
        heelHeightCategory: "4.5~7.5cm",
        width: "ミドル幅",
        sizeOptions: [
            .init(label: "24.0", value: "variant"),
        ],
        backButtonAction: {},
        registrationButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Loading") {
    FitConfirmation(
        variantId: .constant("variant"),
        isLoading: true,
        hasError: false,
        imageUrl: nil,
        brandName: "アンイデアル(An ideal)",
        title: "【ミドル幅/5cmヒール】セミオーダーパンプス",
        heelHeightCategory: "4.5~7.5cm",
        width: "ミドル幅",
        sizeOptions: [
            .init(label: "24.0", value: "variant"),
        ],
        backButtonAction: {},
        registrationButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("With Error") {
    FitConfirmation(
        variantId: .constant("variant"),
        isLoading: false,
        hasError: true,
        imageUrl: nil,
        brandName: "アンイデアル(An ideal)",
        title: "【ミドル幅/5cmヒール】セミオーダーパンプス",
        heelHeightCategory: "4.5~7.5cm",
        width: "ミドル幅",
        sizeOptions: [
            .init(label: "24.0", value: "variant"),
        ],
        backButtonAction: {},
        registrationButtonAction: {}
    )
}
