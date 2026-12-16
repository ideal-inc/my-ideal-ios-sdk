import SwiftUI

@available(iOS 16.0, *)
struct MyPageTop: View {
    var accountPromptProps: AccountPromptProps
    var isAuthenticated: Bool
    var isLoading: Bool
    var hasError: Bool
    var registrationButtonAction: () -> Void
    var logoutButtonAction: () -> Void
    var deleteAccountButtonAction: () -> Void

    var body: some View {
        SheetContent {
            VStack(spacing: .no3) {
                Text("マイページ")
                    .style(.headingM)
                    .foregroundStyle(.semantic.text.primary)

                if !isAuthenticated {
                    AccountPrompt(accountPromptProps)
                }
            }.padding(.vertical, .no3)

            if isLoading {
                LoadingAnimation()
            } else if hasError {
                ErrorMessage(py: .l)
            } else {
                VStack(spacing: 0) {
                    TitleList(text: "アカウント")
                    BasicList(text: "登録シューズ", action: registrationButtonAction)
                    if isAuthenticated {
                        BasicList(text: "ログアウト", action: logoutButtonAction)
                        BasicList(text: "アカウント削除", action: deleteAccountButtonAction)
                    }

                    TitleList(text: "その他")
                    BasicList(text: "サービスの利用方法", destination: URL(string: URLs.guide.rawValue)!)
                    BasicList(text: "プライバシーポリシー", destination: URL(string: URLs.privacyPolicy.rawValue)!)
                }
            }
        }
    }
}

@available(iOS 16.0, *)
#Preview {
    MyPageTop(
        accountPromptProps: .preview,
        isAuthenticated: false,
        isLoading: false,
        hasError: false,
        registrationButtonAction: {},
        logoutButtonAction: {},
        deleteAccountButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Authenticated") {
    MyPageTop(
        accountPromptProps: .preview,
        isAuthenticated: true,
        isLoading: false,
        hasError: false,
        registrationButtonAction: {},
        logoutButtonAction: {},
        deleteAccountButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Loading") {
    MyPageTop(
        accountPromptProps: .preview,
        isAuthenticated: false,
        isLoading: true,
        hasError: false,
        registrationButtonAction: {},
        logoutButtonAction: {},
        deleteAccountButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("With Error") {
    MyPageTop(
        accountPromptProps: .preview,
        isAuthenticated: false,
        isLoading: false,
        hasError: true,
        registrationButtonAction: {},
        logoutButtonAction: {},
        deleteAccountButtonAction: {}
    )
}
