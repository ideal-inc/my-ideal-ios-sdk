import SwiftUI

@available(iOS 16.0, *)
struct BannerContainer: View {
    @EnvironmentObject private var ec: EC
    @EnvironmentObject private var errorHandler: ErrorHandler
    @EnvironmentObject private var registrationSheet: RegistrationSheet
    @State private var shouldDisplayShoeImage: Bool = false
    var product: any ProductProtocol.Type = Product.self

    var body: some View {
        Banner(
            shouldDisplayShoeImage: shouldDisplayShoeImage,
            action: registrationSheet.open
        )
        .task {
            do {
                let result = try await product.get(handle: ec.handle)
                switch result {
                case .notFound:
                    throw CommonError.unexpectedCondition("Product.get() の戻り値が .notFound です。")
                case let .found(product):
                    shouldDisplayShoeImage = [Product.Sex.women, Product.Sex.girls].contains(
                        product.sex
                    )
                }
            } catch {
                errorHandler.handle(error)
            }
        }
    }
}
