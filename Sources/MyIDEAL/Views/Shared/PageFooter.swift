import SwiftUI

@available(iOS 16.0, *)
struct PageFooter<Left: View, Right: View>: View {
    @ViewBuilder var left: Left
    @ViewBuilder var right: Right

    var body: some View {
        HStack(spacing: 0) {
            left
            Spacer(minLength: 0)
            right
        }
        .padding(.horizontal, .no3)
        .frame(height: .no10)
        .background(.semantic.background.primary)
        .compositingGroup()
        .shadow(color: Color.rgb(red: 128, green: 128, blue: 128, opacity: 0.25), radius: 10, x: 0, y: 4)
    }
}

@available(iOS 16.0, *)
#Preview {
    PageFooter(
        left: {
            RoundedButton(text: "戻る", variant: .contrast, size: .m, action: {})
        },
        right: {
            SquareButton(text: "次へ", action: {})
        }
    )
}

@available(iOS 16.0, *)
#Preview("Without Right") {
    PageFooter(
        left: {
            RoundedButton(text: "戻る", variant: .contrast, size: .m, action: {})
        },
        right: {
            EmptyView()
        }
    )
}
