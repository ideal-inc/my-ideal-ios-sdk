import SwiftUI

@available(iOS 16.0, *)
struct CommonFooterLink: View {
    var body: some View {
        Link(destination: URL(string: URLs.guide.rawValue)!) {
            HStack(spacing: .no1) {
                Image(decorative: "helpOutlined", bundle: .assets)
                    .resizable().scaledToFit()
                    .frame(height: 20)

                Text("おすすめサイズとは")
                    .style(.spanMRegular)
                    .foregroundStyle(.semantic.text.lighten)
                    .underline()
            }
        }
    }
}

@available(iOS 16.0, *)
#Preview {
    CommonFooterLink()
}
