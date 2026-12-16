import SwiftUI

@available(iOS 16.0, *)
struct TitleList: View {
    var text: String

    var body: some View {
        HStack(spacing: 0) {
            Text(text)
                .style(.headingM)
                .foregroundStyle(.semantic.text.primary)
            Spacer(minLength: 0)
        }
        .padding(.no2)
        .background(.semantic.background.primary)

        ListDivider()
    }
}

@available(iOS 16.0, *)
#Preview {
    TitleList(text: "カテゴリを選択")
}
