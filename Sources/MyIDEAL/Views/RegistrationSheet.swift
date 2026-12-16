import Foundation

@MainActor
final class RegistrationSheet: ObservableObject {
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

extension RegistrationSheet {
    enum Path: Hashable {
        case trial(TrialSubPath)
        case fit(FitSubPath)
        case completion
    }

    enum TrialSubPath: Hashable {
        case categorySelection, brandAndSizeSelection
    }

    enum FitSubPath: Hashable {
        case categorySelection, brandSelection, sizeSelection, productSelection(isAnIdeal: Bool),
             confirmation(productId: String, color: String)
    }
}
