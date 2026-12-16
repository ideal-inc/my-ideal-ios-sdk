import Foundation

@MainActor
final class SearchFilterSheet: ObservableObject {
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

extension SearchFilterSheet {
    enum Path: Hashable, CaseIterable {
        case sex, size, category, brand, heel, color, toe, width

        var title: String {
            switch self {
            case .sex: "性別"
            case .size: "サイズ"
            case .category: "カテゴリ"
            case .brand: "ブランド"
            case .heel: "ヒールの高さ"
            case .color: "カラー"
            case .toe: "つま先"
            case .width: "幅"
            }
        }
    }
}
