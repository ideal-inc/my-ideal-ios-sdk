import Combine
import Foundation

final class SearchFilterForm: ObservableObject {
    @Published var id: UUID
    @Published var keyword: String {
        didSet { updateId(oldValue, keyword) }
    }

    @Published var sexes: Set<Sex> {
        didSet { updateId(oldValue, sexes) }
    }

    @Published var sizes: Set<Size> {
        didSet { updateId(oldValue, sizes) }
    }

    @Published var categories: Set<Category> {
        didSet { updateId(oldValue, categories) }
    }

    @Published var brandNames: Set<String> {
        didSet { updateId(oldValue, brandNames) }
    }

    @Published var heelHeightCategories: Set<HeelHeightCategory> {
        didSet { updateId(oldValue, heelHeightCategories) }
    }

    @Published var colors: Set<Color> {
        didSet { updateId(oldValue, colors) }
    }

    @Published var toeCategories: Set<ToeCategory> {
        didSet { updateId(oldValue, toeCategories) }
    }

    @Published var widths: Set<Width> {
        didSet { updateId(oldValue, widths) }
    }

    init(
        keyword: String = "",
        sexes: Set<Sex> = [],
        sizes: Set<Size> = [],
        categories: Set<Category> = [],
        brandNames: Set<String> = [],
        heelHeightCategories: Set<HeelHeightCategory> = [],
        colors: Set<Color> = [],
        toeCategories: Set<ToeCategory> = [],
        widths: Set<Width> = []
    ) {
        id = UUID()
        self.keyword = keyword
        self.sexes = sexes
        self.sizes = sizes
        self.categories = categories
        self.brandNames = brandNames
        self.heelHeightCategories = heelHeightCategories
        self.colors = colors
        self.toeCategories = toeCategories
        self.widths = widths
    }

    func clear() {
        keyword = ""
        sexes = []
        sizes = []
        categories = []
        brandNames = []
        heelHeightCategories = []
        colors = []
        toeCategories = []
        widths = []
    }

    private func updateId<T: Equatable>(_ oldValue: T, _ newValue: T) {
        if oldValue != newValue {
            id = UUID()
        }
    }
}

extension SearchFilterForm {
    enum Sex: CaseIterable {
        case women, men

        var label: String {
            switch self {
            case .women: "レディースシューズ"
            case .men: "メンズシューズ"
            }
        }

        var queries: [String] {
            switch self {
            case .women: ["women", "unisex"]
            case .men: ["men", "unisex"]
            }
        }
    }

    typealias Size = FitForm.Size

    enum Category: CaseIterable {
        case casualShoe, sandal, sneaker, slipOn, balletShoe, pump, boot, bootee, rainShoe, laceUpShoe, loafer,
             formalShoe

        var label: String {
            switch self {
            case .casualShoe: "カジュアルシューズ"
            case .sandal: "サンダル"
            case .sneaker: "スニーカー"
            case .slipOn: "スリッポン"
            case .balletShoe: "バレエシューズ"
            case .pump: "パンプス"
            case .boot: "ブーツ"
            case .bootee: "ブーティ"
            case .rainShoe: "レインブーツ・レインシューズ"
            case .laceUpShoe: "レースアップシューズ"
            case .loafer: "ローファー・モカシン・デッキシューズ"
            case .formalShoe: "ビジネスシューズ"
            }
        }

        var query: String {
            switch self {
            case .pump: "パンプス"
            case .sandal: "サンダル"
            case .sneaker: "スニーカー"
            case .loafer: "ローファーモカシンデッキシューズ"
            case .boot: "ブーツ"
            case .bootee: "ブーティ"
            case .formalShoe: "ビジネスシューズ"
            case .casualShoe: "カジュアルシューズ"
            case .slipOn: "スリッポン"
            case .balletShoe: "バレエシューズ"
            case .rainShoe: "レインブーツ・レインシューズ"
            case .laceUpShoe: "レースアップシューズ"
            }
        }
    }

    enum HeelHeightCategory: CaseIterable {
        case short, slightlyShort, slightlyLong, long

        var label: String {
            switch self {
            case .short: "2.5cm未満"
            case .slightlyShort: "2.5~4.5cm未満"
            case .slightlyLong: "4.5~7.5cm未満"
            case .long: "7.5cm以上"
            }
        }

        var query: String {
            switch self {
            case .short: "0-2.5cm"
            case .slightlyShort: "2.5cm-4.5cm"
            case .slightlyLong: "4.5cm-7.5cm"
            case .long: "7.5cm-"
            }
        }
    }

    enum Color: CaseIterable {
        case black, white, gray, brown, beige, green, blue, purple, yellow, pink, red, orange, silver, gold, others

        var label: String {
            switch self {
            case .black: "ブラック"
            case .white: "ホワイト"
            case .gray: "グレー"
            case .brown: "ブラウン"
            case .beige: "ベージュ"
            case .green: "グリーン"
            case .blue: "ブルー"
            case .purple: "パープル"
            case .yellow: "イエロー"
            case .pink: "ピンク"
            case .red: "レッド"
            case .orange: "オレンジ"
            case .silver: "シルバー"
            case .gold: "ゴールド"
            case .others: "その他"
            }
        }

        var query: String {
            switch self {
            case .black: "ブラック"
            case .white: "ホワイト"
            case .gray: "グレー"
            case .brown: "ブラウン"
            case .beige: "ベージュ"
            case .green: "グリーン"
            case .blue: "ブルー"
            case .purple: "パープル"
            case .yellow: "イエロー"
            case .pink: "ピンク"
            case .red: "レッド"
            case .orange: "オレンジ"
            case .silver: "シルバー"
            case .gold: "ゴールド"
            case .others: "その他"
            }
        }
    }

    enum ToeCategory: CaseIterable {
        case pointed, round, square, open, oblique

        var label: String {
            switch self {
            case .pointed: "ポインテッドトゥ"
            case .round: "ラウンドトゥ"
            case .square: "スクエアトゥ"
            case .open: "オープントゥ"
            case .oblique: "オブリークトゥ"
            }
        }

        var image: String {
            switch self {
            case .pointed: "pointedToe"
            case .round: "roundToe"
            case .square: "squareToe"
            case .open: "openToe"
            case .oblique: "obliqueToe"
            }
        }

        var query: String {
            switch self {
            case .pointed: "ポインテッド"
            case .round: "ラウンド"
            case .square: "スクエア"
            case .open: "オープン"
            case .oblique: "オブリーク"
            }
        }
    }

    typealias Width = FitForm.Width
}
