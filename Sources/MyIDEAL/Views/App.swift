import SwiftUI

@available(iOS 16.0, *)
struct App: View {
    @EnvironmentObject private var ec: EC
    @EnvironmentObject private var errorHandler: ErrorHandler
    @EnvironmentObject private var account: Account
    @EnvironmentObject private var registrationSheet: RegistrationSheet
    @EnvironmentObject private var myPageSheet: MyPageSheet

    var body: some View {
        Group {
            if errorHandler.hasError {
                ErrorView()
            } else if account.isLoading {
                LoadingView()
            } else if account.recommendationStatus == nil {
                BannerContainer()
            } else {
                RecommendationContainer()
            }
        }
        .task(id: ec.userId) {
            do {
                try await account.linkAccounts(ec: ec)
            } catch {
                errorHandler.handle(error)
            }
        }
        .sheet(isPresented: $registrationSheet.isPresented, onDismiss: registrationSheet.resetPath) {
            RegistrationContainer()
        }
        .sheet(isPresented: $myPageSheet.isPresented, onDismiss: myPageSheet.resetPath) {
            MyPageContainer()
        }
    }
}
