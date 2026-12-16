import SwiftUI

@available(iOS 16.0, *)
struct MyPageTopContainer: View {
    @EnvironmentObject private var ec: EC
    @EnvironmentObject private var errorHandler: ErrorHandler
    @EnvironmentObject private var account: Account
    @EnvironmentObject private var myPageSheet: MyPageSheet
    @State private var isPresentedConfirmation: Bool = false
    @State private var isPresentedCompletion: Bool = false
    @State private var isLoading: Bool = false
    var user: any UserProtocol.Type = User.self
    var auth: any AuthProtocol = Auth.shared

    var body: some View {
        MyPageTop(
            accountPromptProps: .make(ec: ec, account: account, errorHandler: errorHandler, isLoading: $isLoading),
            isAuthenticated: account.isAuthenticated,
            isLoading: account.isLoading || isLoading,
            hasError: errorHandler.hasError,
            registrationButtonAction: { myPageSheet.navigate(to: .registeredShoesList) },
            logoutButtonAction: {
                Task {
                    do {
                        isLoading = true
                        defer {
                            isLoading = false
                        }
                        _ = try await account.logout(ec: ec)
                    } catch {
                        errorHandler.handle(error)
                    }
                }
            },
            deleteAccountButtonAction: { isPresentedConfirmation = true }
        )
        .alert("アカウント削除", isPresented: $isPresentedConfirmation) {
            Button("戻る") {
                isPresentedConfirmation = false
            }
            Button("削除する") {
                Task {
                    do {
                        isLoading = true
                        defer {
                            isLoading = false
                            isPresentedConfirmation = false
                        }

                        try await user.deleteMe(auth: auth)
                        try await account.logout(ec: ec)

                        // NOTE: await account.logout() は何故か ASWebAuthenticationSession が閉じるのを待てないため、
                        // すぐに isPresentedCompletion = true を実行すると以下のような警告が発生し、次のアラートが開かない。
                        // Attempt to present <SwiftUI.PlatformAlertController: xxxxx> on
                        // <_xxxxxSwiftUI29PresentationHostingControllerVS_7AnyView_: xxxxx>
                        // (from <_xxxxxSwiftUI32NavigationStackHostingControllerVS_7AnyView_: xxxxx>)
                        // while a presentation is in progress.
                        try await Task.sleep(for: .seconds(1))

                        isPresentedCompletion = true
                    } catch {
                        errorHandler.handle(error)
                    }
                }
            }
        } message: {
            Text("アカウントを削除すると、登録靴などの全てのデータが削除されます。\nアカウントを削除してもよいでしょうか。")
        }
        .alert("アカウント削除完了", isPresented: $isPresentedCompletion) {
            Button("閉じる") {
                isPresentedCompletion = false
            }
        } message: {
            Text("アカウントの削除が完了しました。")
        }
    }
}
