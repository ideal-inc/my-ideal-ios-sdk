import SwiftUI

@available(iOS 16.0, *)
struct RoundedButton: View {
    var text: String
    var variant: Variant
    var size: Size
    var action: () -> Void
    private let borderWidth: CGFloat = 2
    private let outerCornerRadius: CGFloat = 26

    var body: some View {
        Button(action: action, label: {
            Text(text)
                .style(.buttonM)
                .foregroundStyle(variant.foregroundColor)
                .frame(height: .buttonM)
                .frame(maxWidth: size.maxWidth)
                .padding(.horizontal, .no3)
                .background(variant.backgroundColor)
                .roundedBorder(cornerRadius: 26, borderWidth: 2, borderColor: variant.borderColor)
        })
    }
}

@available(iOS 16.0, *)
extension RoundedButton {
    enum Variant {
        case contrast, link

        var foregroundColor: Color {
            switch self {
            case .contrast: .semantic.text.primary
            case .link: .semantic.text.contrast
            }
        }

        var backgroundColor: Color {
            switch self {
            case .contrast: .semantic.background.primary
            case .link: .semantic.link.base
            }
        }

        var borderColor: Color? {
            switch self {
            case .contrast: .semantic.border.darken
            case .link: nil
            }
        }
    }

    enum Size {
        case m, full

        var maxWidth: CGFloat? {
            switch self {
            case .m: nil
            case .full: .infinity
            }
        }
    }
}

@available(iOS 16.0, *)
#Preview {
    RoundedButton(text: "スキップする", variant: .contrast, size: .m, action: {})
}
