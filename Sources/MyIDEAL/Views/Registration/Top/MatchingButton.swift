import SwiftUI

@available(iOS 16.0, *)
struct MatchingButton: View {
    var type: ButtonType
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: .no2p5) {
                Image(decorative: type.imageName, bundle: .assets)
                    .resizable().scaledToFit()
                    .frame(width: 52)

                HStack(spacing: 0) {
                    VStack(alignment: .leading, spacing: .no0p5) {
                        Text(type.title)
                            .style(.spanLBold)
                            .foregroundStyle(.semantic.text.primary)

                        Text(type.description)
                            .style(.spanLRegular)
                            .foregroundStyle(.semantic.text.primary)
                            .fixedSize(horizontal: false, vertical: true)
                    }

                    Spacer(minLength: .no1)

                    Image(decorative: "chevronRightOutlined", bundle: .assets)
                        .resizable().scaledToFit()
                        .frame(width: 24, height: 24)
                }
            }
            .padding([.top, .trailing, .bottom], .no2)
            .padding(.leading, .no3)
            .frame(maxWidth: .infinity)
            .background(.semantic.background.primary)
        }
        .buttonStyle(.plain)
    }
}

@available(iOS 16.0, *)
extension MatchingButton {
    enum ButtonType {
        case trial
        case fit

        var title: String {
            switch self {
            case .trial:
                "おためしマッチング"
            case .fit:
                "ぴったりマッチング"
            }
        }

        var description: String {
            switch self {
            case .trial:
                "いつものブランドとサイズから、おすすめサイズを気軽にチェック"
            case .fit:
                "いつもの靴を登録で、高精度のぴったりサイズをチェック"
            }
        }

        var imageName: String {
            switch self {
            case .trial:
                "beginner"
            case .fit:
                "fit"
            }
        }
    }
}

@available(iOS 16.0, *)
#Preview("Trial") {
    MatchingButton(type: .trial, action: {})
}

@available(iOS 16.0, *)
#Preview("Fit") {
    MatchingButton(type: .fit, action: {})
}
