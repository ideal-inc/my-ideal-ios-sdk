import SwiftUI

@available(iOS 16.0, *)
struct ColorCircle: View {
    var color: SearchFilterForm.Color
    var isChecked: Bool
    var action: () -> Void

    var body: some View {
        Button(action: action, label: {
            Group {
                if let code = color.code {
                    Circle()
                        .fill(code)
                } else {
                    Image(decorative: "colorPalette", bundle: .assets)
                        .resizable().scaledToFit()
                }
            }
            .frame(width: .no7, height: .no7)
            .overlay(
                Circle().stroke(color.border, lineWidth: 1)
            )
            .overlay(
                isChecked ? Image(decorative: color.checkImage, bundle: .assets)
                    .resizable().scaledToFit()
                    .frame(height: 24) : nil
            )
        })
        .accessibilityAddTraits(isChecked ? [.isSelected] : [])
    }
}

@available(iOS 16.0, *)
extension SearchFilterForm.Color {
    var code: Color? {
        switch self {
        case .black: .rgb(red: 0, green: 0, blue: 0)
        case .white: .rgb(red: 255, green: 255, blue: 255)
        case .gray: .rgb(red: 130, green: 130, blue: 130)
        case .brown: .rgb(red: 129, green: 96, blue: 76)
        case .beige: .rgb(red: 224, green: 209, blue: 173)
        case .green: .rgb(red: 158, green: 213, blue: 99)
        case .blue: .rgb(red: 77, green: 190, blue: 233)
        case .purple: .rgb(red: 173, green: 142, blue: 239)
        case .yellow: .rgb(red: 254, green: 209, blue: 76)
        case .pink: .rgb(red: 248, green: 175, blue: 215)
        case .red: .rgb(red: 239, green: 86, blue: 99)
        case .orange: .rgb(red: 249, green: 129, blue: 64)
        case .silver: .rgb(red: 201, green: 202, blue: 202)
        case .gold: .rgb(red: 193, green: 171, blue: 5)
        case .others: nil
        }
    }

    var border: Color {
        switch self {
        case .white: .semantic.border.base
        default: .clear
        }
    }

    var checkImage: String {
        switch self {
        case .white: "checkBoldOutlined"
        default: "checkBoldOutlinedWhite"
        }
    }
}

@available(iOS 16.0, *)
#Preview {
    ColorCircle(color: .green, isChecked: false, action: {})
}

@available(iOS 16.0, *)
#Preview("With Checked") {
    ColorCircle(color: .green, isChecked: true, action: {})
}

@available(iOS 16.0, *)
#Preview("White") {
    ColorCircle(color: .white, isChecked: false, action: {})
}

@available(iOS 16.0, *)
#Preview("White With Checked") {
    ColorCircle(color: .white, isChecked: true, action: {})
}

@available(iOS 16.0, *)
#Preview("Other") {
    ColorCircle(color: .others, isChecked: false, action: {})
}

@available(iOS 16.0, *)
#Preview("Other With Checked") {
    ColorCircle(color: .others, isChecked: true, action: {})
}
