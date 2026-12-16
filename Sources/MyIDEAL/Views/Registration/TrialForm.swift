import Combine

final class TrialForm: ObservableObject {
    @Published var category: Category?
    @Published var brand: String?
    @Published var size: String?

    init(category: Category? = nil, brand: String? = nil, size: String? = nil) {
        self.category = category
        self.brand = brand
        self.size = size
    }

    func validate() -> Bool {
        category != nil && brand != nil && size != nil
    }
}

extension TrialForm {
    enum Category: CaseIterable {
        case pump, sandal, sneaker, loafer, formalShoe

        var label: String {
            switch self {
            case .pump: "パンプス"
            case .sandal: "サンダル"
            case .sneaker: "スニーカー"
            case .loafer: "ローファー"
            case .formalShoe: "ビジネスシューズ"
            }
        }

        var image: String {
            switch self {
            case .pump: "pump"
            case .sandal: "sandal"
            case .sneaker: "sneaker"
            case .loafer: "loafer"
            case .formalShoe: "formalShoe"
            }
        }

        var query: String {
            switch self {
            case .pump: "パンプス"
            case .sandal: "サンダル"
            case .sneaker: "スニーカー"
            case .loafer: "ローファーモカシンデッキシューズ"
            case .formalShoe: "ビジネスシューズ"
            }
        }
    }
}
