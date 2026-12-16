import SwiftUI

@available(iOS 16.0, *)
struct RegistrationTopContainer: View {
    @EnvironmentObject private var registrationSheet: RegistrationSheet

    var body: some View {
        RegistrationTop(trialButtonAction: {
            registrationSheet.navigate(to: .trial(.categorySelection))
        }, fitButtonAction: {
            registrationSheet.navigate(to: .fit(.categorySelection))
        })
    }
}
