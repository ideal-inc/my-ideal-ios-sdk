import SwiftUI

@available(iOS 16.0, *)
struct LoadingAnimation: View {
    var body: some View {
        ProgressView()
            .accessibilityLabel("ロード中")
            .controlSize(.large)
            .padding(.vertical, 100)
            .tint(.semantic.secondary.lighten)
    }
}

@available(iOS 16.0, *)
#Preview {
    LoadingAnimation()
}
