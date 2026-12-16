import SwiftUI

@available(iOS 16.0, *)
struct SelectableListWithImage<Content: View>: View {
    var text: String
    var isChecked: Bool
    var action: () -> Void
    @ViewBuilder var content: Content

    var body: some View {
        Button(action: action, label: {
            VStack(spacing: 0) {
                Spacer(minLength: 0)

                HStack(spacing: 0) {
                    HStack(spacing: .no3) {
                        content

                        Text(text)
                            .style(.spanSBold)
                            .foregroundStyle(.semantic.text.primary)
                    }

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
            .frame(height: .no10)
        })
        .accessibilityAddTraits(isChecked ? [.isSelected] : [])
    }
}

@available(iOS 16.0, *)
#Preview {
    SelectableListWithImage(
        text: "ナイキ",
        isChecked: false,
        action: {},
        content: {
            Color.semantic.background.lighten
                .frame(width: 40, height: 40)
        }
    )
}

@available(iOS 16.0, *)
#Preview("Checked") {
    SelectableListWithImage(
        text: "ナイキ",
        isChecked: true,
        action: {},
        content: {
            Color.semantic.background.lighten
                .frame(width: 40, height: 40)
        }
    )
}

@available(iOS 16.0, *)
#Preview("Checked And Too Long Text") {
    SelectableListWithImage(
        text: "とても長いブランド名のダミーテキストですとても長いブランド名のダミーテキストです",
        isChecked: true,
        action: {},
        content: {
            Color.semantic.background.lighten
                .frame(width: 40, height: 40)
        }
    )
}
