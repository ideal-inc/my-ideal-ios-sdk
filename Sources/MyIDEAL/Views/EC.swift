import Foundation

@MainActor
final class EC: ObservableObject {
    @Published private(set) var handle: String
    @Published private(set) var userId: String?

    init(handle: String, userId: String?) {
        self.handle = handle
        self.userId = userId
    }

    func update(handle: String, userId: String?) {
        guard self.handle != handle || self.userId != userId else { return }
        self.handle = handle
        self.userId = userId
    }
}
