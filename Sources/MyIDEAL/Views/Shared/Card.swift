import SwiftUI

@available(iOS 16.0, *)
struct Card<Content: View, FooterLink: View>: View {
    var title: String?
    var shouldDisplayIcon: Bool = false
    @ViewBuilder var footerLink: FooterLink
    @ViewBuilder var content: Content

    var body: some View {
        LazyVStack(spacing: .no4) {
            VStack(spacing: .no2p5) {
                if let title {
                    HStack(spacing: .no1) {
                        if shouldDisplayIcon {
                            Image(decorative: "sparkles", bundle: .assets)
                                .resizable().scaledToFit()
                                .frame(height: .no3)
                        }

                        Text(title).style(.spanLRegular).foregroundStyle(.semantic.text.primary)
                    }
                    .frame(maxWidth: .infinity, minHeight: .no3, alignment: .leading)
                }

                content
            }

            HStack(spacing: 0) {
                Image("logo", bundle: .assets)
                    .resizable().scaledToFit()
                    .frame(height: 18)
                    .accessibilityLabel("my IDEAL")
                Spacer(minLength: 0)
                footerLink
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.no3)
        .background(.semantic.background.primary)
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .shadow(color: Color.rgb(red: 60, green: 60, blue: 60, opacity: 0.1), radius: 16, x: 0, y: 0)
    }
}

@available(iOS 16.0, *)
#Preview {
    Card(
        title: "あなたへのおすすめサイズ",
        footerLink: {
            CommonFooterLink()
        },
        content: {
            Text("24.5 cm がおすすめです")
                .style(.spanMRegular)
                .foregroundStyle(.semantic.text.primary)
        }
    )
}

@available(iOS 16.0, *)
#Preview("With Icon") {
    Card(
        title: "あなたへのおすすめサイズ",
        shouldDisplayIcon: true,
        footerLink: {
            CommonFooterLink()
        },
        content: {
            Text("24.5 cm がおすすめです")
                .style(.spanMRegular)
                .foregroundStyle(.semantic.text.primary)
        }
    )
}

@available(iOS 16.0, *)
#Preview("Without Title") {
    Card(
        footerLink: {
            CommonFooterLink()
        },
        content: {
            Text("24.5 cm がおすすめです")
                .style(.spanMRegular)
                .foregroundStyle(.semantic.text.primary)
        }
    )
}
