import SwiftUI

@available(iOS 16.0, *)
struct RegistrationContainer: View {
    @EnvironmentObject private var ec: EC
    @EnvironmentObject private var errorHandler: ErrorHandler
    @EnvironmentObject private var account: Account
    @EnvironmentObject private var registrationSheet: RegistrationSheet
    @EnvironmentObject private var myPageSheet: MyPageSheet
    @StateObject private var trialForm = TrialForm()
    @StateObject private var fitForm = FitForm()
    @StateObject private var searchFilterForm = SearchFilterForm()

    var body: some View {
        VStack(spacing: 0) {
            RegistrationHeader(
                isLoading: account.isLoading,
                isAuthenticated: account.isAuthenticated,
                closeButtonAction: registrationSheet.close,
                loginButtonAction: {
                    Task {
                        do {
                            try await account.login(ec: ec)
                        } catch {
                            errorHandler.handle(error)
                        }
                    }
                },
                accountButtonAction: {
                    registrationSheet.close()
                    myPageSheet.open()
                }
            )

            NavigationStack(path: $registrationSheet.path) {
                RegistrationTopContainer()
                    .interactiveDismissDisabled()
                    .navigationDestination(for: RegistrationSheet.Path.self) { path in
                        switch path {
                        case let .trial(sub):
                            switch sub {
                            case .categorySelection:
                                TrialCategorySelectionContainer(form: trialForm)
                                    .navigationBarBackButtonHidden()
                            case .brandAndSizeSelection:
                                TrialBrandAndSizeSelectionContainer(form: trialForm)
                                    .navigationBarBackButtonHidden()
                            }

                        case let .fit(sub):
                            switch sub {
                            case .categorySelection:
                                FitCategorySelectionContainer(form: fitForm)
                                    .navigationBarBackButtonHidden()
                            case .brandSelection:
                                FitBrandSelectionContainer(form: fitForm)
                                    .navigationBarBackButtonHidden()
                            case .sizeSelection:
                                FitSizeSelectionContainer(fitForm: fitForm, searchFilterForm: searchFilterForm)
                                    .navigationBarBackButtonHidden()
                            case let .productSelection(isAnIdeal):
                                FitProductSelectionContainer(searchFilterForm: searchFilterForm, isAnIdeal: isAnIdeal)
                                    .navigationBarBackButtonHidden()
                            case let .confirmation(productId, color):
                                FitConfirmationContainer(
                                    searchFilterForm: searchFilterForm,
                                    productId: productId,
                                    color: color
                                )
                                .navigationBarBackButtonHidden()
                            }

                        case .completion:
                            CompletionContainer()
                                .navigationBarBackButtonHidden()
                        }
                    }
            }
        }
        .presentationCornerRadiusIfAvailable(32)
    }
}
