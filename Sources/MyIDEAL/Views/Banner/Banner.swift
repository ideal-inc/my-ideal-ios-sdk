import SwiftUI

@available(iOS 16.0, *)
struct Banner: View {
    var shouldDisplayShoeImage: Bool
    var action: () -> Void

    var body: some View {
        Card(
            title: "あなたにおすすめサイズ",
            shouldDisplayIcon: true,
            footerLink: { BannerFooterLink() },
            content: {
                Button(action: action) {
                    HStack(spacing: 0) {
                        HStack(spacing: .no1) {
                            if shouldDisplayShoeImage {
                                Image(decorative: "shoe", bundle: .assets)
                                    .resizable().scaledToFit()
                                    .frame(height: .no3)
                            }

                            Text("ぴったりなサイズを探す")
                                .style(size: 14, weight: .medium, lineHeight: 21, letterSpacingEm: 0.1)
                                .foregroundStyle(.semantic.text.primary)
                        }

                        Spacer(minLength: 0)
                        Image(decorative: "chevronRightOutlined", bundle: .assets)
                            .resizable().scaledToFit()
                            .frame(height: .no2p5)
                    }
                    .padding(.vertical, .no1p5)
                    .padding(.leading, .no3)
                    .padding(.trailing, .no1)
                    .background(.primitive.black.no300)
                    .clipShape(RoundedRectangle(cornerRadius: 30))
                }
            }
        )
    }
}

@available(iOS 16.0, *)
#Preview {
    Banner(shouldDisplayShoeImage: true, action: {})
}

@available(iOS 16.0, *)
#Preview("Without Shoe Image") {
    Banner(shouldDisplayShoeImage: false, action: {})
}
