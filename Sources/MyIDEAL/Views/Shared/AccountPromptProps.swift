import SwiftUI

struct AccountPromptProps {
    var isLoading: Bool
    var createAccountButtonAction: () -> Void
    var loginButtonAction: () -> Void
}

extension AccountPromptProps {
    /// Preview / テスト用の no-op データ。
    static let preview = AccountPromptProps(
        isLoading: false,
        createAccountButtonAction: {},
        loginButtonAction: {}
    )
}

@MainActor
@available(iOS 16.0, *)
extension AccountPromptProps {
    /// EnvironmentObject を解決した Container から `AccountPromptProps` を生成するファクトリ。
    static func make(
        ec: EC,
        account: Account,
        errorHandler: ErrorHandler,
        isLoading: Binding<Bool> = .constant(false)
    ) -> AccountPromptProps {
        AccountPromptProps(
            isLoading: account.isLoading || isLoading.wrappedValue,
            createAccountButtonAction: {
                Task {
                    do {
                        isLoading.wrappedValue = true
                        defer {
                            isLoading.wrappedValue = false
                        }
                        try await account.login(signUp: true, ec: ec)
                    } catch {
                        errorHandler.handle(error)
                    }
                }
            },
            loginButtonAction: {
                Task {
                    do {
                        isLoading.wrappedValue = true
                        defer {
                            isLoading.wrappedValue = false
                        }
                        try await account.login(ec: ec)
                    } catch {
                        errorHandler.handle(error)
                    }
                }
            }
        )
    }
}
