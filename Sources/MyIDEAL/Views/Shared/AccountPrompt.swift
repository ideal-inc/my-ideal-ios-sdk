import SwiftUI

@available(iOS 16.0, *)
struct AccountPrompt: View {
    var isLoading: Bool
    var createAccountButtonAction: () -> Void
    var loginButtonAction: () -> Void

    var body: some View {
        VStack(spacing: .no2p5) {
            VStack(spacing: .no1p5) {
                Text("アカウントを作成しませんか？")
                    .style(.headingM)
                    .foregroundStyle(.semantic.text.primary)

                SVGImageView.decorative(UIImage(named: "accountCircleFill", in: .assets, with: nil)!)
                    .frame(width: 44, height: 44)

                Text("アカウントを作成することで、おすすめサイズをいつでも確認することができます。")
                    .style(.paragraphM)
                    .foregroundStyle(.semantic.text.primary)
            }

            VStack(spacing: .no2) {
                RoundedButton(text: "アカウントを作成する", variant: .link, size: .m, action: createAccountButtonAction)
                    .disabled(isLoading)

                Button(action: loginButtonAction, label: {
                    Text("ログインはこちら")
                        .style(.spanMRegular)
                        .foregroundStyle(.semantic.link.base)
                        .underline()
                }).disabled(isLoading)
            }
        }
        .frame(width: .contentInner)
        .padding(.vertical, .no3)
        .padding(.horizontal, .no2p5)
        .background(.semantic.background.primary)
        .roundedBorder(cornerRadius: .no1, borderWidth: 1, borderColor: .semantic.border.base)
    }
}

@available(iOS 16.0, *)
extension AccountPrompt {
    /// `AccountPromptProps` の値から `AccountPrompt` を生成する便利イニシャライザ。
    init(_ props: AccountPromptProps) {
        self.init(
            isLoading: props.isLoading,
            createAccountButtonAction: props.createAccountButtonAction,
            loginButtonAction: props.loginButtonAction
        )
    }
}

@available(iOS 16.0, *)
#Preview {
    AccountPrompt(.preview)
}
