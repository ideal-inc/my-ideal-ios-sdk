import Combine

final class FitForm: ObservableObject {
    @Published var category: Category?
    @Published var brand: Brand?
    @Published var size: Size?
    @Published var width: Width?

    init(
        category: Category? = nil,
        brand: Brand? = nil,
        size: Size? = .no24p0,
        width: Width? = .middle
    ) {
        self.category = category
        self.brand = brand
        self.size = size
        self.width = width
    }
}

extension FitForm {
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

        var searchFilterFormCategory: SearchFilterForm.Category {
            switch self {
            case .pump: .pump
            case .sandal: .sandal
            case .sneaker: .sneaker
            case .loafer: .loafer
            case .formalShoe: .formalShoe
            }
        }

        static func from(displayName: String) throws -> Self {
            switch displayName {
            case "パンプス": .pump
            case "サンダル": .sandal
            case "スニーカー": .sneaker
            case "ローファー": .loafer
            case "ビジネスシューズ": .formalShoe
            default: throw CommonError.unexpectedCondition("displayName の値が想定外です。")
            }
        }
    }

    /// NOTE: 表示名が動的に決定するため、状態として管理している。
    struct Brand: Hashable {
        var displayName: String
        var brandNames: Set<String>
    }

    enum Size: CaseIterable {
        case no19p5, no20p0, no20p5, no21p0, no21p5, no22p0, no22p5, no23p0, no23p5, no24p0, no24p5, no25p0, no25p5,
             no26p0, no26p5, no27p0

        var label: String {
            switch self {
            case .no19p5: "19.5cm"
            case .no20p0: "20.0cm"
            case .no20p5: "20.5cm"
            case .no21p0: "21.0cm"
            case .no21p5: "21.5cm"
            case .no22p0: "22.0cm"
            case .no22p5: "22.5cm"
            case .no23p0: "23.0cm"
            case .no23p5: "23.5cm"
            case .no24p0: "24.0cm"
            case .no24p5: "24.5cm"
            case .no25p0: "25.0cm"
            case .no25p5: "25.5cm"
            case .no26p0: "26.0cm"
            case .no26p5: "26.5cm"
            case .no27p0: "27.0cm"
            }
        }

        var query: String {
            switch self {
            case .no19p5: "19.5"
            case .no20p0: "20.0"
            case .no20p5: "20.5"
            case .no21p0: "21.0"
            case .no21p5: "21.5"
            case .no22p0: "22.0"
            case .no22p5: "22.5"
            case .no23p0: "23.0"
            case .no23p5: "23.5"
            case .no24p0: "24.0"
            case .no24p5: "24.5"
            case .no25p0: "25.0"
            case .no25p5: "25.5"
            case .no26p0: "26.0"
            case .no26p5: "26.5"
            case .no27p0: "27.0"
            }
        }

        /// サイズが空文字列の単品は登録の対象外とする。
        static var unsupported = ""
    }

    enum Width: CaseIterable {
        case slim, middle, wide

        var label: String {
            switch self {
            case .slim: "スリム幅"
            case .middle: "ミドル幅"
            case .wide: "ワイド幅"
            }
        }

        var query: String {
            switch self {
            case .slim: "slim"
            case .middle: "middle"
            case .wide: "wide"
            }
        }
    }
}
