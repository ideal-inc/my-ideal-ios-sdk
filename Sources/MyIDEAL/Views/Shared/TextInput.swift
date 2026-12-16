import SwiftUI

@available(iOS 16.0, *)
struct TextInput: View {
    var placeholder: String
    @Binding var text: String

    var body: some View {
        HStack(spacing: .no1) {
            Image(decorative: "searchOutlined", bundle: .assets)
                .resizable().scaledToFit()
                .frame(height: 24)

            TextField(text: $text) {
                Text(placeholder)
                    .foregroundStyle(.semantic.text.lighten)
            }
            .style(.spanSRegular)
            .frame(maxWidth: .infinity)
            .accessibilityAddTraits(.isSearchField)
        }
        .padding(.vertical, .no0p5)
        .padding(.horizontal, .no1)
        .background(.semantic.background.secondary)
        .clipShape(RoundedRectangle(cornerRadius: 4))
    }
}

@available(iOS 16.0, *)
#Preview {
    TextInput(placeholder: "ブランド名で検索", text: .constant(""))
}

@available(iOS 16.0, *)
#Preview("With Text") {
    TextInput(placeholder: "ブランド名で検索", text: .constant("ナイキ"))
}
