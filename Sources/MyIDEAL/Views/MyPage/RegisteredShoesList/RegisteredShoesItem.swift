import SwiftUI

@available(iOS 16.0, *)
struct RegisteredShoesItem: View {
    var imageUrl: URL?
    var brandName: String
    var title: String
    var sizeName: String
    var heelHeightCategory: String?
    var deleteButtonAction: () -> Void

    var body: some View {
        HStack(spacing: .no1) {
            if let imageUrl {
                AsyncImage(url: imageUrl) { image in
                    image.resizable()
                } placeholder: {
                    ProgressView().tint(.semantic.secondary.lighten)
                }
                .frame(width: 100, height: 100).scaledToFit()
                .accessibilityHidden(true)
            } else {
                Image(decorative: "defaultProductImage", bundle: .assets)
                    .resizable()
                    .frame(width: 100, height: 100).scaledToFit()
            }

            HStack(spacing: 0) {
                VStack(alignment: .leading, spacing: .no0p5) {
                    Text(brandName)
                        .style(.spanMBold)
                        .foregroundStyle(.semantic.text.primary)
                        .lineLimit(1)

                    Text(title)
                        .style(.spanMRegular)
                        .foregroundStyle(.semantic.text.lighten)
                        .lineLimit(2)

                    HStack(spacing: .no1) {
                        Text("サイズ")
                            .style(.spanSRegular)
                            .foregroundStyle(.semantic.text.lighten)

                        Text(sizeName)
                            .style(.spanMBold)
                            .foregroundStyle(.semantic.text.primary)
                    }

                    if let heelHeightCategory {
                        HStack(spacing: .no1) {
                            Text("ヒール高")
                                .style(.spanSRegular)
                                .foregroundStyle(.semantic.text.lighten)

                            Text(heelHeightCategory)
                                .style(.spanMBold)
                                .foregroundStyle(.semantic.text.primary)
                        }
                    }
                }

                Spacer(minLength: .no2)

                Button(action: deleteButtonAction) {
                    Image("deleteOutlined", bundle: .assets)
                        .resizable().scaledToFit()
                        .frame(height: 28)
                        .accessibilityLabel("削除")
                }
            }
        }
        .frame(height: 134)
        .padding(.horizontal, .no2p5)
        .background(.semantic.background.primary)
    }
}

@available(iOS 16.0, *)
#Preview {
    RegisteredShoesItem(
        imageUrl: nil,
        brandName: "An ideal",
        title: "ポインテッドトゥセミオーダーパンプス",
        sizeName: "23.5",
        heelHeightCategory: "4.5~7.5cm",
        deleteButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Without Heel Height Category") {
    RegisteredShoesItem(
        imageUrl: nil,
        brandName: "An ideal",
        title: "ポインテッドトゥセミオーダーパンプス",
        sizeName: "23.5",
        heelHeightCategory: nil,
        deleteButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("With Too Long String") {
    RegisteredShoesItem(
        imageUrl: nil,
        brandName: String(repeating: "あ", count: 50),
        title: String(repeating: "あ", count: 50),
        sizeName: "23.5",
        heelHeightCategory: "4.5~7.5cm",
        deleteButtonAction: {}
    )
}
