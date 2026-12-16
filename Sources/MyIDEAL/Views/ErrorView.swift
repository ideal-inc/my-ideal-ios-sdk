import SwiftUI

@available(iOS 16.0, *)
struct ErrorView: View {
    var body: some View {
        Card(footerLink: { CommonFooterLink() }, content: { ErrorMessage(py: .s) })
    }
}

@available(iOS 16.0, *)
#Preview {
    ErrorView()
}
