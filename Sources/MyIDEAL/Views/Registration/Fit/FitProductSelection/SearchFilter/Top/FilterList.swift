import SwiftUI

@available(iOS 16.0, *)
struct FilterList: View {
    var title: String
    var texts: [String]
    var action: () -> Void

    var body: some View {
        Button(action: action, label: {
            HStack(spacing: 0) {
                Text(title)
                    .style(.spanSBold)
                    .foregroundStyle(.semantic.text.primary)

                Spacer(minLength: .no2)

                HStack(spacing: .no1) {
                    if texts.isEmpty {
                        Text("選択する")
                            .style(.spanSRegular)
                            .foregroundStyle(.semantic.text.primary)
                    } else {
                        Text(texts.joined(separator: "、"))
                            .style(.spanSBold)
                            .foregroundStyle(.semantic.text.primary)
                            .lineLimit(1)
                    }

                    Image(decorative: "chevronRightOutlined", bundle: .assets)
                        .resizable().scaledToFit()
                        .frame(height: .no3)
                }
            }
            .padding(.no2)
            .background(.semantic.background.primary)
        })
        ListDivider()
    }
}

@available(iOS 16.0, *)
#Preview {
    FilterList(
        title: "カテゴリ",
        texts: [],
        action: {}
    )
}

@available(iOS 16.0, *)
#Preview("With Texts") {
    FilterList(
        title: "カテゴリ",
        texts: ["パンプス"],
        action: {}
    )
}

@available(iOS 16.0, *)
#Preview("With Too Many Texts") {
    FilterList(
        title: "カテゴリ",
        texts: ["パンプス", "カジュアルシューズ", "サンダル", "ビジネスシューズ"],
        action: {}
    )
}
