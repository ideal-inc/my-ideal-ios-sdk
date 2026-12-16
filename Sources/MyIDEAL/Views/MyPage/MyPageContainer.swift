import SwiftUI

@available(iOS 16.0, *)
struct MyPageContainer: View {
    @EnvironmentObject private var myPageSheet: MyPageSheet

    var body: some View {
        VStack(spacing: 0) {
            MyPageHeader(
                shouldDisplayChevronLeftButton: myPageSheet.canBack,
                chevronLeftButtonAction: myPageSheet.back,
                closeButtonAction: myPageSheet.close
            )

            NavigationStack(path: $myPageSheet.path) {
                MyPageTopContainer()
                    .interactiveDismissDisabled()
                    .navigationDestination(for: MyPageSheet.Path.self) { path in
                        switch path {
                        case .registeredShoesList:
                            RegisteredShoesListContainer()
                                .navigationBarBackButtonHidden()
                        }
                    }
            }
        }
        .presentationCornerRadiusIfAvailable(32)
    }
}
