import SwiftUI

/// キャンパスのサイズよりも SVG を大きくしたい時に使う構造体。
/// リサイズには .frame() を使い、width と height を両方指定すること。
struct SVGImageView: UIViewRepresentable {
    let image: UIImage

    init(_ image: UIImage) {
        self.image = image
    }

    func makeUIView(context _: Context) -> UIImageView {
        let imageView = UIImageView(image: image)
        imageView.contentMode = .scaleAspectFit
        return imageView
    }

    func updateUIView(_ uiView: UIImageView, context _: Context) {
        uiView.image = image
    }
}

extension SVGImageView {
    static func decorative(_ image: UIImage) -> some View {
        Self(image).accessibilityHidden(true)
    }
}

#Preview {
    SVGImageView(UIImage(systemName: "star.fill")!)
        .frame(width: 44, height: 44)
}
