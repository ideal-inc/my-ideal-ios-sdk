import SwiftUI

@available(iOS 16.0, *)
struct SearchFilterHeader: View {
    var title: String
    var shouldDisplayChevronLeftButton: Bool
    var chevronLeftButtonAction: () -> Void

    var body: some View {
        ZStack {
            Color.semantic.background.primary

            HStack(spacing: 0) {
                Spacer(minLength: 0)
                Text(title)
                    .style(.headingM)
                    .foregroundStyle(.semantic.text.primary)
                    .offset(y: 8)
                Spacer(minLength: 0)
            }

            HStack(spacing: 0) {
                if shouldDisplayChevronLeftButton {
                    Button(action: chevronLeftButtonAction) {
                        Image("chevronLeftOutlined", bundle: .assets)
                            .resizable().scaledToFit()
                            .frame(width: .no3)
                            .accessibilityLabel("戻る")
                    }
                    .offset(x: 16, y: 8)
                }

                Spacer(minLength: 0)
            }
        }
        .frame(height: .no8)
    }
}

@available(iOS 16.0, *)
#Preview {
    SearchFilterHeader(
        title: "絞り込み",
        shouldDisplayChevronLeftButton: false,
        chevronLeftButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("With Chevron Left Button") {
    SearchFilterHeader(
        title: "性別",
        shouldDisplayChevronLeftButton: true,
        chevronLeftButtonAction: {}
    )
}
