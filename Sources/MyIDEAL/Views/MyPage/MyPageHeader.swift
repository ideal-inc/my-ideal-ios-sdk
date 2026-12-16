import SwiftUI

@available(iOS 16.0, *)
struct MyPageHeader: View {
    var shouldDisplayChevronLeftButton: Bool
    var chevronLeftButtonAction: () -> Void
    var closeButtonAction: () -> Void

    var body: some View {
        ZStack {
            Color.semantic.background.primary

            HStack(spacing: 0) {
                if shouldDisplayChevronLeftButton {
                    Button(action: chevronLeftButtonAction) {
                        Image("chevronLeftOutlined", bundle: .assets)
                            .resizable().scaledToFit()
                            .frame(width: .no3, height: .no3)
                            .accessibilityLabel("戻る")
                    }
                } else {
                    Color.clear
                        .frame(width: .no3, height: .no3)
                        .allowsHitTesting(false)
                        .accessibilityHidden(true)
                }

                Spacer(minLength: 0)

                Image("logo", bundle: .assets)
                    .resizable().scaledToFit()
                    .frame(height: 22)
                    .accessibilityLabel("my IDEAL")

                Spacer(minLength: 0)

                Button(action: closeButtonAction) {
                    Image("closeOutlined", bundle: .assets)
                        .resizable().scaledToFit()
                        .frame(width: .no3, height: .no3)
                        .accessibilityLabel("閉じる")
                }
            }
        }
        .frame(height: .no3)
        .padding(.top, .no3)
        .padding(.trailing, .no3)
        .padding(.bottom, .no1)
        .padding(.leading, .no2)
    }
}

@available(iOS 16.0, *)
#Preview {
    MyPageHeader(
        shouldDisplayChevronLeftButton: false,
        chevronLeftButtonAction: {},
        closeButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("With Chevron Left Button") {
    MyPageHeader(
        shouldDisplayChevronLeftButton: true,
        chevronLeftButtonAction: {},
        closeButtonAction: {}
    )
}
