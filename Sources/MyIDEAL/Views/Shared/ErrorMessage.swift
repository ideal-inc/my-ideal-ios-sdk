import SwiftUI

@available(iOS 16.0, *)
struct ErrorMessage: View {
    var py: Py

    var body: some View {
        VStack(spacing: .no4) {
            SVGImageView.decorative(UIImage(named: "errorOutlinedLighten", in: .assets, with: nil)!)
                .frame(width: .no5, height: .no5)

            VStack(spacing: .no1) {
                Text("データの取得に失敗しました")
                    .style(.spanLBold)
                    .foregroundStyle(.semantic.text.lighten)

                Text("しばらく経ってから\n再読み込みをお試しください")
                    .style(.paragraphM)
                    .foregroundStyle(.semantic.text.lighten)
                    .multilineTextAlignment(.center)
                    .fixedSize()
            }
        }.padding(.vertical, py.rawValue)
    }
}

@available(iOS 16.0, *)
extension ErrorMessage {
    enum Py: CGFloat {
        case s = 3
        case m = 5
        case l = 10
    }
}

@available(iOS 16.0, *)
#Preview {
    ErrorMessage(py: .m)
}
