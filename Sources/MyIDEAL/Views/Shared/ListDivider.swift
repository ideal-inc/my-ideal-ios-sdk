import SwiftUI

@available(iOS 16.0, *)
struct ListDivider: View {
    var body: some View {
        Divider().background(.semantic.border.lighten)
    }
}

@available(iOS 16.0, *)
#Preview {
    ListDivider()
}
