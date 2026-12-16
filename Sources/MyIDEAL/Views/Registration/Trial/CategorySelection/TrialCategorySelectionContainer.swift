import SwiftUI

@available(iOS 16.0, *)
struct TrialCategorySelectionContainer: View {
    @EnvironmentObject private var registrationSheet: RegistrationSheet
    @ObservedObject var form: TrialForm

    var body: some View {
        TrialCategorySelection(
            form: form,
            nextButtonAction: { registrationSheet.navigate(to: .trial(.brandAndSizeSelection)) },
            backButtonAction: { registrationSheet.back() }
        )
    }
}
