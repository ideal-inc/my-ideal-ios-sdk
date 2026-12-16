import SwiftUI

@available(iOS 16.0, *)
struct CompletionContainer: View {
    @EnvironmentObject private var ec: EC
    @EnvironmentObject private var errorHandler: ErrorHandler
    @EnvironmentObject private var account: Account
    @EnvironmentObject private var registrationSheet: RegistrationSheet
    @State private var isPresentedConfirmation: Bool = false
    @State private var isPresentedCompletion: Bool = false

    var body: some View {
        Completion(
            accountPromptProps: .make(ec: ec, account: account, errorHandler: errorHandler),
            isAuthenticated: account.isAuthenticated,
            hasError: errorHandler.hasError,
            backButtonAction: registrationSheet.back,
            finishButtonAction: registrationSheet.close
        )
        .onAppear {
            Task {
                do {
                    try await account.mutate(ec: ec)
                } catch {
                    errorHandler.handle(error)
                }
            }
        }
    }
}
