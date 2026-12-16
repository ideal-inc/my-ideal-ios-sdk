import SwiftUI

@available(iOS 16.0, *)
struct RegistrationHeader: View {
    var isLoading: Bool
    var isAuthenticated: Bool
    var closeButtonAction: () -> Void
    var loginButtonAction: () -> Void
    var accountButtonAction: () -> Void

    var body: some View {
        ZStack {
            Color.semantic.background.primary

            HStack(spacing: 0) {
                Spacer(minLength: 0)
                Image("logo", bundle: .assets)
                    .resizable().scaledToFit()
                    .frame(width: 97)
                    .accessibilityLabel("my IDEAL")
                    .offset(y: 8)
                Spacer(minLength: 0)
            }

            HStack(spacing: 0) {
                Button(action: closeButtonAction) {
                    Image("closeOutlined", bundle: .assets)
                        .resizable().scaledToFit()
                        .frame(width: .no3)
                        .accessibilityLabel("閉じる")
                }
                .offset(x: 16, y: 8)

                Spacer(minLength: 0)

                if isAuthenticated {
                    Button(action: accountButtonAction) {
                        SVGImageView(UIImage(named: "accountCircleFill", in: .assets, with: nil)!)
                            .frame(width: .no4, height: .no4)
                            .accessibilityLabel("アカウント")
                    }
                    .disabled(isLoading)
                    .offset(x: -24, y: 8)
                } else {
                    Chip(
                        variant: .outlined,
                        color: .primary,
                        size: .xl,
                        text: "ログイン",
                        disabled: isLoading,
                        action: loginButtonAction
                    )
                    .disabled(isLoading)
                    .offset(x: -16, y: 4)
                }
            }
        }
        .frame(height: .no8)
    }
}

@available(iOS 16.0, *)
#Preview {
    RegistrationHeader(
        isLoading: false,
        isAuthenticated: false,
        closeButtonAction: {},
        loginButtonAction: {},
        accountButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Authenticated") {
    RegistrationHeader(
        isLoading: false,
        isAuthenticated: true,
        closeButtonAction: {},
        loginButtonAction: {},
        accountButtonAction: {}
    )
}
