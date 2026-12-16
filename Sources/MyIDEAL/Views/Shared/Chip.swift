import SwiftUI

@available(iOS 16.0, *)
struct Chip: View {
    var variant: Variant
    var color: Color
    var size: Size
    var text: String
    var iconName: String?
    var disabled: Bool
    var action: () -> Void

    init(
        variant: Variant,
        color: Color,
        size: Size,
        text: String,
        iconName: String? = nil,
        disabled: Bool = false,
        action: @escaping () -> Void
    ) {
        self.variant = variant
        self.color = color
        self.size = size
        self.text = text
        self.iconName = iconName
        self.disabled = disabled
        self.action = action
    }

    var body: some View {
        Button(action: action) {
            HStack(spacing: 2) {
                Text(text)
                    .style(styleConfig.textStyle)
                    .foregroundStyle(styleConfig.foregroundColor)

                if let iconName {
                    Image(decorative: iconName, bundle: .assets)
                        .resizable().scaledToFit()
                        .frame(width: 16, height: 16)
                }
            }
            .frame(height: styleConfig.height)
            .padding(.leading, styleConfig.paddingLeading)
            .padding(.trailing, styleConfig.paddingTrailing)
            .background(styleConfig.backgroundColor)
            .roundedBorder(cornerRadius: 16, borderWidth: 1, borderColor: styleConfig.borderColor)
        }
        .buttonStyle(.plain)
        .disabled(disabled)
    }

    private var styleConfig: StyleConfig {
        StyleConfig(variant: variant, color: color, size: size, hasIcon: iconName != nil, disabled: disabled)
    }
}

@available(iOS 16.0, *)
extension Chip {
    enum Variant {
        case contained, outlined
    }

    enum Color {
        case primary, lighten, secondary
    }

    enum Size {
        case s, m, l, xl
    }
}

@available(iOS 16.0, *)
extension Chip {
    struct StyleConfig {
        var variant: Variant
        var color: Color
        var size: Size
        var hasIcon: Bool
        var disabled: Bool

        var foregroundColor: SwiftUI.Color {
            switch (variant, color, disabled) {
            case (.contained, .primary, _):
                .semantic.text.contrast
            case (.contained, _, false):
                .semantic.text.primary
            case (.contained, _, true):
                .semantic.text.disabled
            case (.outlined, _, _):
                .semantic.text.primary
            }
        }

        var backgroundColor: SwiftUI.Color {
            switch (variant, color, disabled) {
            case (.contained, .primary, false):
                .semantic.primary.base
            case (.contained, .primary, true):
                .semantic.primary.lighten
            case (.contained, _, false):
                .semantic.background.secondary
            case (.contained, _, true):
                .semantic.primary.disabled
            case (.outlined, _, _):
                .semantic.background.primary
            }
        }

        var borderColor: SwiftUI.Color? {
            switch (variant, color) {
            case (.outlined, .primary):
                .semantic.border.darken
            case (.outlined, .lighten):
                .semantic.border.base
            case (.outlined, .secondary):
                .semantic.secondary.base
            case (.contained, _):
                nil
            }
        }

        var height: CGFloat {
            switch size {
            case .s: 24
            case .m: 26
            case .l: 30
            case .xl: 32
            }
        }

        var textStyle: TextStyle {
            switch size {
            case .s: .buttonXs
            case .m: .buttonXs
            case .l: .buttonS
            case .xl: .buttonS
            }
        }

        var paddingLeading: CGFloat {
            switch size {
            case .s: .no1p5
            case .m, .l, .xl: .no2
            }
        }

        var paddingTrailing: CGFloat {
            switch (hasIcon, size) {
            case (false, .s):
                .no1p5
            case (false, _):
                .no2
            case (true, .s):
                .no0p5
            case (true, _):
                .no1
            }
        }
    }
}

@available(iOS 16.0, *)
#Preview {
    Chip(variant: .contained, color: .primary, size: .l, text: "スニーカー", action: {})
}

@available(iOS 16.0, *)
#Preview("With Icon") {
    Chip(
        variant: .outlined,
        color: .secondary,
        size: .m,
        text: "スニーカー",
        iconName: "closeOutlined",
        action: {}
    )
}
