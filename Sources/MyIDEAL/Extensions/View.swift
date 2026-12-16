import SwiftUI

extension View {
    @ViewBuilder
    func presentationCornerRadiusIfAvailable(_ cornerRadius: CGFloat?) -> some View {
        if #available(iOS 16.4, *) {
            presentationCornerRadius(cornerRadius)
        } else {
            self
        }
    }

    @ViewBuilder
    func presentationBackgroundIfAvailable(_ style: some ShapeStyle) -> some View {
        if #available(iOS 16.4, *) {
            presentationBackground(style)
        } else {
            self
        }
    }

    @ViewBuilder
    func roundedBorder(cornerRadius: CGFloat, borderWidth: CGFloat, borderColor: Color?) -> some View {
        if let borderColor {
            clipShape(RoundedRectangle(cornerRadius: cornerRadius - borderWidth))
                .padding(borderWidth)
                .background(borderColor)
                .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
        } else {
            clipShape(RoundedRectangle(cornerRadius: cornerRadius - borderWidth))
        }
    }
}

extension View {
    func readSize(onChange: @escaping (CGSize) -> Void) -> some View {
        background(
            GeometryReader { geometryProxy in
                Color.clear
                    .preference(key: SizePreferenceKey.self, value: geometryProxy.size)
            }
        )
        .onPreferenceChange(SizePreferenceKey.self, perform: onChange)
    }
}

private struct SizePreferenceKey: PreferenceKey {
    static var defaultValue: CGSize = .zero
    static func reduce(value _: inout CGSize, nextValue _: () -> CGSize) {}
}
