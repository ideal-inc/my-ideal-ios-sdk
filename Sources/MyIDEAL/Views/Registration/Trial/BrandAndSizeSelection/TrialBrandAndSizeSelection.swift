import SwiftUI

@available(iOS 16.0, *)
struct TrialBrandAndSizeSelection: View {
    @ObservedObject var form: TrialForm
    var isLoading: Bool
    var hasError: Bool
    var brandOptions: [SelectInput<String>.Option]
    var sizeOptions: [SelectInput<String>.Option]
    var brandInputAction: () -> Void
    var backButtonAction: () -> Void
    var registrationButtonAction: () -> Void

    var body: some View {
        SheetContent {
            Text("よく履くブランドとサイズを教えてください")
                .style(.headingM)
                .foregroundStyle(.semantic.text.primary)
                .padding(.vertical, .no3)

            if isLoading {
                LoadingAnimation()
            } else if hasError {
                ErrorMessage(py: .l)
            } else {
                VStack(spacing: .no3) {
                    LabeledSelectInput(
                        label: "ブランド",
                        options: brandOptions,
                        value: $form.brand,
                        action: brandInputAction
                    )
                    LabeledSelectInput(label: "サイズ", options: sizeOptions, value: $form.size)
                }
                .frame(width: .contentInner)
                .padding(.vertical, .no3)
            }
        }

        PageFooter(left: {
            Button(action: backButtonAction, label: {
                Text("戻る")
                    .style(.buttonM)
                    .foregroundStyle(.semantic.text.primary)
            })
        }, right: {
            SquareButton(text: "登録する", action: registrationButtonAction)
                .disabled(isLoading || !form.validate())
        })
    }
}

@available(iOS 16.0, *)
#Preview {
    TrialBrandAndSizeSelection(
        form: TrialForm(category: .pump, brand: nil, size: nil),
        isLoading: false,
        hasError: false,
        brandOptions: [
            .init(label: "アンイデアル(An ideal)", value: "アンイデアル(An ideal)"),
        ],
        sizeOptions: [
            .init(label: "23.5", value: "xxxx"),
        ],
        brandInputAction: {},
        backButtonAction: {},
        registrationButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("With Brand") {
    TrialBrandAndSizeSelection(
        form: TrialForm(category: .pump, brand: "アンイデアル(An ideal)", size: nil),
        isLoading: false,
        hasError: false,
        brandOptions: [
            .init(label: "アンイデアル(An ideal)", value: "アンイデアル(An ideal)"),
        ],
        sizeOptions: [
            .init(label: "23.5", value: "xxxx"),
        ],
        brandInputAction: {},
        backButtonAction: {},
        registrationButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("With Brand And Size") {
    TrialBrandAndSizeSelection(
        form: TrialForm(category: .pump, brand: "アンイデアル(An ideal)", size: "xxxx"),
        isLoading: false,
        hasError: false,
        brandOptions: [
            .init(label: "アンイデアル(An ideal)", value: "アンイデアル(An ideal)"),
        ],
        sizeOptions: [
            .init(label: "23.5", value: "xxxx"),
        ],
        brandInputAction: {},
        backButtonAction: {},
        registrationButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Loading") {
    TrialBrandAndSizeSelection(
        form: TrialForm(category: .pump, brand: nil, size: nil),
        isLoading: true,
        hasError: false,
        brandOptions: [],
        sizeOptions: [],
        brandInputAction: {},
        backButtonAction: {},
        registrationButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("With Error") {
    TrialBrandAndSizeSelection(
        form: TrialForm(category: .pump, brand: nil, size: nil),
        isLoading: false,
        hasError: true,
        brandOptions: [],
        sizeOptions: [],
        brandInputAction: {},
        backButtonAction: {},
        registrationButtonAction: {}
    )
}
