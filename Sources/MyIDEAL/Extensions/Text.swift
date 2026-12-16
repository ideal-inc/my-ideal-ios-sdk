import SwiftUI

enum TextStyle: String {
    case headingXl
    case headingL
    case headingM
    case spanXxlBold
    case spanXlBold
    case spanLBold
    case spanLRegular
    case spanMBold
    case spanMRegular
    case spanSBold
    case spanSRegular
    case spanXsBold
    case spanXsRegular
    case paragraphL
    case paragraphM
    case paragraphS
    case buttonL
    case buttonM
    case buttonS
    case buttonXs
}

extension TextStyle {
    var size: CGFloat {
        switch self {
        case .headingXl: 26
        case .headingL: 24
        case .headingM: 16
        case .spanXxlBold: 24
        case .spanXlBold: 20
        case .spanLBold: 16
        case .spanLRegular: 16
        case .spanMBold: 14
        case .spanMRegular: 14
        case .spanSBold: 12
        case .spanSRegular: 12
        case .spanXsBold: 10
        case .spanXsRegular: 10
        case .paragraphL: 16
        case .paragraphM: 14
        case .paragraphS: 12
        case .buttonL: 16
        case .buttonM: 14
        case .buttonS: 12
        case .buttonXs: 10
        }
    }

    /// NOTE: 想定よりフォントが細いため、Figma の指定より一段階大きいウェイトにしている。
    var weight: UIFont.Weight {
        switch self {
        case .headingXl: .bold
        case .headingL: .bold
        case .headingM: .bold
        case .spanXxlBold: .bold
        case .spanXlBold: .bold
        case .spanLBold: .bold
        case .spanLRegular: .regular
        case .spanMBold: .bold
        case .spanMRegular: .regular
        case .spanSBold: .bold
        case .spanSRegular: .regular
        case .spanXsBold: .bold
        case .spanXsRegular: .regular
        case .paragraphL: .regular
        case .paragraphM: .regular
        case .paragraphS: .regular
        case .buttonL: .bold
        case .buttonM: .bold
        case .buttonS: .bold
        case .buttonXs: .bold
        }
    }

    var lineHeightPercentage: CGFloat {
        switch self {
        case .headingXl: 130
        case .headingL: 130
        case .headingM: 130
        case .spanXxlBold: 130
        case .spanXlBold: 130
        case .spanLBold: 130
        case .spanLRegular: 130
        case .spanMBold: 130
        case .spanMRegular: 130
        case .spanSBold: 130
        case .spanSRegular: 130
        case .spanXsBold: 130
        case .spanXsRegular: 130
        case .paragraphL: 150
        case .paragraphM: 150
        case .paragraphS: 150
        case .buttonL: 120
        case .buttonM: 120
        case .buttonS: 120
        case .buttonXs: 120
        }
    }
}

@available(iOS 16.0, *)
private struct TextStyleModifier: ViewModifier {
    var uiFont: UIFont
    var lineSpacing: CGFloat
    var tracking: CGFloat = 0

    nonisolated init(_ style: TextStyle) {
        uiFont = .systemFont(ofSize: style.size, weight: style.weight)
        let lineHeight = style.size * style.lineHeightPercentage / 100
        lineSpacing = lineHeight - uiFont.lineHeight
    }

    nonisolated init(size: CGFloat, weight: UIFont.Weight, lineHeight: CGFloat, letterSpacingEm: CGFloat) {
        uiFont = .systemFont(ofSize: size, weight: weight)
        lineSpacing = lineHeight - uiFont.lineHeight

        // NOTE: 想定より間隔が広いため、0.9 倍している。
        tracking = size * letterSpacingEm * 0.9
    }

    func body(content: Content) -> some View {
        content
            .font(.init(uiFont))
            .lineSpacing(lineSpacing)
            .padding(.vertical, lineSpacing / 2)
            .tracking(tracking)
    }
}

@available(iOS 16.0, *)
extension Text {
    func style(_ style: TextStyle) -> some View {
        modifier(TextStyleModifier(style))
    }

    func style(size: CGFloat, weight: UIFont.Weight, lineHeight: CGFloat, letterSpacingEm: CGFloat) -> some View {
        modifier(TextStyleModifier(
            size: size,
            weight: weight,
            lineHeight: lineHeight,
            letterSpacingEm: letterSpacingEm
        ))
    }
}

@available(iOS 16.0, *)
extension TextField {
    func style(_ style: TextStyle) -> some View {
        modifier(TextStyleModifier(style))
    }

    func style(size: CGFloat, weight: UIFont.Weight, lineHeight: CGFloat, letterSpacingEm: CGFloat) -> some View {
        modifier(TextStyleModifier(
            size: size,
            weight: weight,
            lineHeight: lineHeight,
            letterSpacingEm: letterSpacingEm
        ))
    }
}
