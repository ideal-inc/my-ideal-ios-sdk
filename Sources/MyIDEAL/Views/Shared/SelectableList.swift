import SwiftUI

@available(iOS 16.0, *)
struct SelectableList: View {
    var text: String
    var isChecked: Bool
    var action: () -> Void

    var body: some View {
        Button(action: action, label: {
            VStack(spacing: 0) {
                Spacer(minLength: 0)

                HStack(spacing: 0) {
                    Text(text)
                        .style(.spanMBold)
                        .foregroundStyle(.semantic.text.primary)

                    Spacer(minLength: .no2)

                    if isChecked {
                        Image(decorative: "checkBoldOutlined", bundle: .assets)
                            .resizable().scaledToFit()
                            .frame(height: 24)
                    }
                }
                .padding(.horizontal, .no2)

                Spacer(minLength: 0)

                ListDivider()
            }
            .frame(height: .no7)
        })
        .accessibilityAddTraits(isChecked ? [.isSelected] : [])
    }
}

@available(iOS 16.0, *)
#Preview {
    SelectableList(text: "23.5 cm", isChecked: false, action: {})
}

@available(iOS 16.0, *)
#Preview("Checked") {
    SelectableList(text: "23.5 cm", isChecked: true, action: {})
}

@available(iOS 16.0, *)
#Preview("Checked And Too Long Text") {
    SelectableList(
        text: "とても長いサイズ名のダミーテキストですとても長いサイズ名のダミーテキストです",
        isChecked: true,
        action: {}
    )
}
