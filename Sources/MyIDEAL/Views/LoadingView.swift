import SwiftUI

@available(iOS 16.0, *)
struct LoadingView: View {
    var body: some View {
        Card(footerLink: { CommonFooterLink() }, content: { LoadingAnimation() })
    }
}

@available(iOS 16.0, *)
#Preview {
    LoadingView()
}
