import SwiftUI

@available(iOS 16.0, *)
struct BannerFooterLink: View {
    var body: some View {
        Link(destination: URL(string: URLs.guide.rawValue)!) {
            Text("ご利用方法はこちら")
                .style(.spanMRegular)
                .foregroundStyle(.semantic.text.primary)
                .underline()
        }
    }
}

@available(iOS 16.0, *)
#Preview {
    BannerFooterLink()
}
