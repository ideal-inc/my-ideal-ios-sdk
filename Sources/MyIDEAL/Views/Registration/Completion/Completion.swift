internal import Lottie
import SwiftUI

@available(iOS 16.0, *)
struct Completion: View {
    var accountPromptProps: AccountPromptProps
    var isAuthenticated: Bool
    var hasError: Bool
    var backButtonAction: () -> Void
    var finishButtonAction: () -> Void

    var body: some View {
        SheetContent {
            VStack(spacing: .no3) {
                Text("シューズの登録が完了しました")
                    .style(.headingM)
                    .foregroundStyle(.semantic.text.primary)

                if hasError {
                    ErrorMessage(py: .l)
                } else {
                    VStack(spacing: .no3) {
                        LottieView(animation: .named("completion", bundle: .animations))
                            .playing()
                            .frame(width: 100, height: 100)

                        Text(String.insertBreak([
                            "商品", "ページ", "で", "おすすめ", "サイズ", "が", "見れ", "る", "よう", "に", "なり", "まし", "た！", "お買い物", "を",
                            "お楽しみ", "くだ", "さい✨",
                        ]))
                        .style(.paragraphM)
                        .foregroundStyle(.semantic.text.primary)
                    }
                    .padding(.top, .no2)
                    .frame(width: .contentInner)
                }

                if !isAuthenticated {
                    AccountPrompt(accountPromptProps)
                }
            }
            .padding(.top, .no3)
        }

        PageFooter(left: {
            Button(action: backButtonAction, label: {
                Text("戻る")
                    .style(.buttonM)
                    .foregroundStyle(.semantic.text.primary)
            })
        }, right: {
            SquareButton(text: "商品ページへ戻る", action: finishButtonAction)
        })
    }
}

@available(iOS 16.0, *)
#Preview {
    Completion(
        accountPromptProps: .preview,
        isAuthenticated: false,
        hasError: false,
        backButtonAction: {},
        finishButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Authenticated") {
    Completion(
        accountPromptProps: .preview,
        isAuthenticated: true,
        hasError: false,
        backButtonAction: {},
        finishButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("With Error") {
    Completion(
        accountPromptProps: .preview,
        isAuthenticated: false,
        hasError: true,
        backButtonAction: {},
        finishButtonAction: {}
    )
}
