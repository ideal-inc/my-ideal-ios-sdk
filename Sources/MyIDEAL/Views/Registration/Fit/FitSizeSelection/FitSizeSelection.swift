import SwiftUI

@available(iOS 16.0, *)
struct FitSizeSelection: View {
    @Namespace private var labelNamespace
    @ObservedObject var form: FitForm
    var hasError: Bool
    var isAnIdeal: Bool
    var backButtonAction: () -> Void
    var changeButtonAction: () -> Void
    var nextButtonAction: () -> Void

    var body: some View {
        SheetContent {
            Text("登録する商品のサイズを教えてください")
                .style(.headingM)
                .foregroundStyle(.semantic.text.primary)
                .padding(.vertical, .no3)

            if hasError {
                ErrorMessage(py: .l)
            } else {
                VStack(spacing: .no3) {
                    VStack(alignment: .leading, spacing: .no2) {
                        HStack(spacing: 0) {
                            Text("選択中のアイテム")
                                .style(.spanMRegular)
                                .foregroundStyle(.semantic.text.primary)

                            Spacer(minLength: 0)

                            Chip(
                                variant: .outlined,
                                color: .lighten,
                                size: .l,
                                text: "変更する",
                                action: changeButtonAction
                            )
                        }

                        HStack(spacing: .no3) {
                            Text("カテゴリ")
                                .style(.spanMRegular)
                                .foregroundStyle(.semantic.text.primary)
                                .fixedSize()

                            Text(form.category?.label ?? "")
                                .style(.spanLBold)
                                .foregroundStyle(.semantic.text.primary)
                                .lineLimit(1)
                        }
                        .padding(.vertical, .no0p5)

                        HStack(spacing: .no3) {
                            Text("ブランド")
                                .style(.spanMRegular)
                                .foregroundStyle(.semantic.text.primary)
                                .fixedSize()

                            Text(form.brand?.displayName ?? "")
                                .style(.spanLBold)
                                .foregroundStyle(.semantic.text.primary)
                                .lineLimit(1)
                        }
                        .padding(.vertical, .no0p5)
                    }
                    .padding(.no2)
                    .background(.semantic.background.lighten)

                    if isAnIdeal {
                        VStack(alignment: .leading, spacing: .no2) {
                            Text("このブランドでよく選ぶ幅")
                                .style(.spanMBold)
                                .foregroundStyle(.semantic.text.primary)
                                .accessibilityLabeledPair(role: .label, id: "width", in: labelNamespace)

                            SelectInput(
                                options: FitForm.Width.allCases.map {
                                    SelectInput.Option(label: $0.label, value: $0)
                                },
                                value: $form.width
                            )
                            .accessibilityLabeledPair(role: .content, id: "width", in: labelNamespace)
                        }
                    }

                    VStack(alignment: .leading, spacing: .no2) {
                        Text("このブランドでよく選ぶサイズ")
                            .style(.spanMBold)
                            .foregroundStyle(.semantic.text.primary)
                            .accessibilityLabeledPair(role: .label, id: "size", in: labelNamespace)

                        SelectInput(
                            options: FitForm.Size.allCases.map {
                                SelectInput.Option(label: $0.label, value: $0)
                            },
                            value: $form.size
                        )
                        .accessibilityLabeledPair(role: .content, id: "size", in: labelNamespace)
                    }
                }
                .frame(width: .contentInner)
                .padding(.vertical, .no3)
            }
        }

        PageFooter(left: {
            Button(action: backButtonAction) {
                Text("戻る")
                    .style(.buttonM)
                    .foregroundStyle(.semantic.text.primary)
            }
        }, right: {
            SquareButton(text: "次へ", action: nextButtonAction)
        })
    }
}

@available(iOS 16.0, *)
#Preview {
    FitSizeSelection(
        form: FitForm(
            category: .pump,
            brand: FitForm.Brand(displayName: "ヴェリココ(velikoko)", brandNames: ["ヴェリココ(velikoko)"]),
            size: .no24p0,
            width: .middle
        ),
        hasError: false,
        isAnIdeal: false,
        backButtonAction: {},
        changeButtonAction: {},
        nextButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("With AnIdeal") {
    FitSizeSelection(
        form: FitForm(
            category: .pump,
            brand: FitForm.Brand(displayName: "アンイデアル(An ideal)", brandNames: ["アンイデアル(An ideal)"]),
            size: .no24p0,
            width: .middle
        ),
        hasError: false,
        isAnIdeal: true,
        backButtonAction: {},
        changeButtonAction: {},
        nextButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("With Error") {
    FitSizeSelection(
        form: FitForm(
            category: .pump,
            brand: FitForm.Brand(displayName: "ヴェリココ(velikoko)", brandNames: ["ヴェリココ(velikoko)"]),
            size: .no24p0,
            width: .middle
        ),
        hasError: true,
        isAnIdeal: false,
        backButtonAction: {},
        changeButtonAction: {},
        nextButtonAction: {}
    )
}
