import SwiftUI

@available(iOS 16.0, *)
struct ProductItem: View {
    var imageUrl: URL?
    var brandName: String
    var title: String
    var heelHeightCategory: String?
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 0) {
                if let imageUrl {
                    AsyncImage(url: imageUrl) { image in
                        image.resizable()
                    } placeholder: {
                        ProgressView().tint(.semantic.secondary.lighten)
                    }
                    .frame(maxWidth: 125, maxHeight: 125)
                    .aspectRatio(1, contentMode: .fit)
                    .accessibilityHidden(true)
                } else {
                    Image(decorative: "defaultProductImage", bundle: .assets)
                        .resizable()
                        .frame(maxWidth: 125, maxHeight: 125)
                        .aspectRatio(1, contentMode: .fit)
                }

                VStack(alignment: .leading, spacing: .no0p5) {
                    Text(brandName)
                        .style(.spanXsBold)
                        .foregroundStyle(.semantic.text.primary)
                        .lineLimit(1)

                    Text(title)
                        .style(.spanXsRegular)
                        .foregroundStyle(.semantic.text.lighten)
                        .lineLimit(1)

                    if let heelHeightCategory {
                        Text("ヒール高：\(heelHeightCategory)")
                            .style(.spanXsRegular)
                            .foregroundStyle(.semantic.text.lighten)
                            .lineLimit(1)
                    }

                    Spacer(minLength: 0)
                }
                .padding(.top, .no2)
                .padding(.horizontal, .no1)
                .frame(height: .no10)
            }
        }
    }
}

@available(iOS 16.0, *)
#Preview {
    ProductItem(
        imageUrl: nil,
        brandName: "An ideal",
        title: "ポインテッドトゥセミオーダーパンプス",
        heelHeightCategory: "4.5~7.5cm",
        action: {}
    )
}

@available(iOS 16.0, *)
#Preview("Without Heel Height Category") {
    ProductItem(
        imageUrl: nil,
        brandName: "An ideal",
        title: "ポインテッドトゥセミオーダーパンプス",
        heelHeightCategory: nil,
        action: {}
    )
}

@available(iOS 16.0, *)
#Preview("With Too Long String") {
    ProductItem(
        imageUrl: nil,
        brandName: String(repeating: "あ", count: 50),
        title: String(repeating: "あ", count: 50),
        heelHeightCategory: "4.5~7.5cm",
        action: {}
    )
}
