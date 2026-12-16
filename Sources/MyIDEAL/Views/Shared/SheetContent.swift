import SwiftUI

@available(iOS 16.0, *)
struct SheetContent<Content: View>: View {
    @ViewBuilder var content: Content

    var body: some View {
        ZStack {
            Color.semantic.background.primary.ignoresSafeArea()

            ScrollView {
                HStack(spacing: 0) {
                    Spacer(minLength: 0)
                    VStack(spacing: 0) {
                        content
                    }.frame(maxWidth: .content)
                    Spacer(minLength: 0)
                }
                .padding(.bottom, .no10)
            }
        }
    }
}

@available(iOS 16.0, *)
#Preview {
    SheetContent {
        Text("シートの本文がここに表示されます")
            .style(.spanMRegular)
            .foregroundStyle(.semantic.text.primary)
    }
}
