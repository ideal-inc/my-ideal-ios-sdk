import Foundation

@available(iOS 16.0, *)
@MainActor
final class ErrorHandler: ObservableObject {
    @Published private(set) var hasError: Bool
    private let onError: MyIDEALView.OnError

    init(onError: @escaping MyIDEALView.OnError) {
        hasError = false
        self.onError = onError
    }

    func handle(_ error: Error) {
        if let error = error as? URLError {
            switch error.code {
            case .cancelled:
                return
            default:
                onError(error)
                hasError = true
            }
        } else {
            onError(error)
            hasError = true
        }
    }
}
