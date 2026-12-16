import SwiftUI

@available(iOS 16.0, *)
struct TrialCategorySelection: View {
    @ObservedObject var form: TrialForm
    var nextButtonAction: () -> Void
    var backButtonAction: () -> Void

    var body: some View {
        SheetContent {
            Text("よく履く靴を教えてください")
                .style(.headingM)
                .foregroundStyle(.semantic.text.primary)
                .padding(.vertical, .no3)

            VStack(spacing: 0) {
                ForEach(TrialForm.Category.allCases, id: \.self) { category in
                    SelectableListWithImage(
                        text: category.label,
                        isChecked: form.category == category,
                        action: {
                            form.category = category
                            form.brand = nil
                            form.size = nil
                        },
                        content: {
                            Image(decorative: category.image, bundle: .assets)
                                .resizable().scaledToFit()
                                .frame(height: 30)
                        }
                    )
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
            SquareButton(text: "次へ", action: nextButtonAction)
                .disabled(form.category == nil)
        })
    }
}

@available(iOS 16.0, *)
#Preview {
    TrialCategorySelection(
        form: TrialForm(category: nil),
        nextButtonAction: {},
        backButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("With Value") {
    TrialCategorySelection(
        form: TrialForm(category: .pump),
        nextButtonAction: {},
        backButtonAction: {}
    )
}
