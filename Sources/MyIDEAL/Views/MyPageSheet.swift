import Foundation

@MainActor
final class MyPageSheet: ObservableObject {
    @Published var isPresented: Bool
    @Published var path: [Path]

    init() {
        isPresented = false
        path = []
    }

    func open() {
        isPresented = true
    }

    func close() {
        isPresented = false
        resetPath()
    }

    var canBack: Bool {
        !path.isEmpty
    }

    func back() {
        guard canBack else { return }
        path.removeLast()
    }

    func navigate(to next: Path) {
        path.append(next)
    }

    func resetPath() {
        path = []
    }
}

extension MyPageSheet {
    enum Path: Hashable {
        case registeredShoesList
    }
}
