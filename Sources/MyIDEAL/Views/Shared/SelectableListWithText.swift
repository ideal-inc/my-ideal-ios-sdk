import SwiftUI

@available(iOS 16.0, *)
struct SelectableListWithText: View {
    var title: String
    var text: String
    var isChecked: Bool
    var action: () -> Void

    var body: some View {
        Button(action: action, label: {
            VStack(spacing: 0) {
                Spacer(minLength: 0)

                HStack(spacing: .no0p5) {
                    VStack(alignment: .leading, spacing: 0) {
                        Text(title)
                            .style(.spanMBold)
                            .foregroundStyle(.semantic.text.primary)

                        Text(text)
                            .style(.spanXsRegular)
                            .foregroundStyle(.semantic.text.lighten)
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
            .frame(height: .no8)
        })
        .accessibilityAddTraits(isChecked ? [.isSelected] : [])
    }
}

@available(iOS 16.0, *)
#Preview {
    SelectableListWithText(
        title: "スニーカー",
        text: "普段よく履くカジュアルなシューズ",
        isChecked: false,
        action: {}
    )
}

@available(iOS 16.0, *)
#Preview("Checked") {
    SelectableListWithText(
        title: "スニーカー",
        text: "普段よく履くカジュアルなシューズ",
        isChecked: true,
        action: {}
    )
}

@available(iOS 16.0, *)
#Preview("Checked And Too Long Text") {
    SelectableListWithText(
        title: "とても長いブランド名のダミーテキストですとても長いブランド名のダミーテキストです",
        text: "とても長い説明文のダミーテキストですとても長い説明文のダミーテキストです",
        isChecked: true,
        action: {}
    )
}
