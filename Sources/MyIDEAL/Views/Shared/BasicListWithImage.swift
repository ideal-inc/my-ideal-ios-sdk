import SwiftUI

@available(iOS 16.0, *)
struct BasicListWithImage<Content: View>: View {
    var title: String
    var iconName: String?
    var action: () -> Void
    var content: Content

    init(
        title: String,
        iconName: String? = nil,
        action: @escaping () -> Void,
        @ViewBuilder content: () -> Content
    ) {
        self.title = title
        self.iconName = iconName
        self.action = action
        self.content = content()
    }

    var body: some View {
        Button(action: action) {
            HStack(spacing: .no2) {
                HStack(spacing: .no3) {
                    content

                    Text(title)
                        .style(.spanSBold)
                        .foregroundStyle(.semantic.text.primary)
                        .lineLimit(1)
                }

                Spacer(minLength: 0)

                if let iconName {
                    Image(decorative: iconName, bundle: .assets)
                        .resizable().scaledToFit()
                        .frame(width: 24, height: 24)
                }
            }
            .padding(.no2)
            .frame(height: 80)
            .background(.semantic.background.primary)
        }
        .buttonStyle(.plain)

        ListDivider()
    }
}

@available(iOS 16.0, *)
#Preview {
    BasicListWithImage(
        title: "スニーカー",
        iconName: "chevronRightOutlined",
        action: {},
        content: {
            Color.semantic.background.lighten
                .frame(width: 40, height: 40)
        }
    )
}

@available(iOS 16.0, *)
#Preview("With Too Long Title") {
    BasicListWithImage(
        title: "とても長いブランド名のダミーテキストですとても長いブランド名のダミーテキストです",
        iconName: "chevronRightOutlined",
        action: {},
        content: {
            Color.semantic.background.lighten
                .frame(width: 40, height: 40)
        }
    )
}
