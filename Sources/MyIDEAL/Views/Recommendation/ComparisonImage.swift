import SwiftUI

@available(iOS 16.0, *)
struct ComparisonImage: View {
    var selectedTag: String
    var option: Option
    @State private var opacity: Double = 1

    var body: some View {
        ZStack {
            Image(decorative: getFootImage(option), bundle: .assets)
                .resizable().scaledToFit()
                .frame(width: 99, height: 263)
                .position(x: (99 / 2) + 140, y: (263 / 2) - 13)

            if option.toe != .unavailable {
                Image(option.toe.chipImage!, bundle: .assets)
                    .resizable().scaledToFit()
                    .frame(width: 130)
                    .accessibilityLabel(option.toe.alt!)
                    .position(x: (130 / 2) + 24, y: (42 / 2) + 38)
            }

            Image(option.width.chipImage, bundle: .assets)
                .resizable().scaledToFit()
                .frame(width: 125)
                .accessibilityLabel(option.width.alt)
                .position(x: (125 / 2) + 24, y: (61 / 2) + 77)

            if option.heel != .unavailable {
                Image(option.heel.chipImage!, bundle: .assets)
                    .resizable().scaledToFit()
                    .frame(width: 157)
                    .accessibilityLabel(option.heel.alt!)
                    .position(x: (157 / 2) + 24, y: (56 / 2) + 154)
            }
        }
        .frame(width: 263, height: 237)
        .opacity(opacity)
        .onChange(of: selectedTag) { _ in
            opacity = 0.3
            withAnimation(.easeOut(duration: 0.5)) {
                opacity = 1
            }
        }
    }
}

@available(iOS 16.0, *)
extension ComparisonImage {
    func getFootImage(_ option: Option) -> String {
        switch (option.toe, option.width, option.heel) {
        case (.unavailable, .fit, .unavailable): "comparison/foot/non-fit-non"
        case (.unavailable, _, .unavailable): "comparison/foot/non-gray-non"
        case (.fit, .fit, .fit): "comparison/foot/fit-fit-fit"
        case (_, .fit, .fit): "comparison/foot/gray-fit-fit"
        case (.fit, _, .fit): "comparison/foot/fit-gray-fit"
        case (_, _, .fit): "comparison/foot/gray-gray-fit"
        case (.fit, .fit, _): "comparison/foot/fit-fit-gray"
        case (_, .fit, _): "comparison/foot/gray-fit-gray"
        case (.fit, _, _): "comparison/foot/fit-gray-gray"
        case (_, _, _): "comparison/foot/gray-gray-gray"
        }
    }
}

@available(iOS 16.0, *)
extension ComparisonImage {
    struct Option {
        var toe: ToeComparison
        var width: WidthComparison
        var heel: HeelComparison
    }

    enum ToeComparison: String {
        case unavailable, tight, slightlytight, fit, slightlyloose, loose

        var chipImage: String? {
            switch self {
            case .unavailable: nil
            case let comparison: "comparison/chip/toe/\(comparison.rawValue)"
            }
        }

        var alt: String? {
            switch self {
            case .unavailable: nil
            case .tight: "つま先細め"
            case .slightlytight: "つま先やや細め"
            case .fit: "つま先ぴったり"
            case .slightlyloose: "つま先やや広め"
            case .loose: "つま先広め"
            }
        }
    }

    enum WidthComparison: String {
        case tight, slightlytight, fit, slightlyloose, loose

        var chipImage: String {
            "comparison/chip/width/\(rawValue)"
        }

        var alt: String {
            switch self {
            case .tight: "幅細め"
            case .slightlytight: "幅やや細め"
            case .fit: "幅ぴったり"
            case .slightlyloose: "幅やや広め"
            case .loose: "幅広め"
            }
        }
    }

    enum HeelComparison: String {
        case unavailable, tight, slightlytight, fit, slightlyloose, loose

        var chipImage: String? {
            switch self {
            case .unavailable: nil
            case let comparison: "comparison/chip/heel/\(comparison.rawValue)"
            }
        }

        var alt: String? {
            switch self {
            case .unavailable: nil
            case .tight: "かかと狭め"
            case .slightlytight: "かかとやや狭め"
            case .fit: "かかとぴったり"
            case .slightlyloose: "かかとやや広め"
            case .loose: "かかと広め"
            }
        }
    }
}

@available(iOS 16.0, *)
#Preview("Non Fit Non") {
    ComparisonImage(
        selectedTag: "26.0",
        option: .init(toe: .unavailable, width: .fit, heel: .unavailable)
    )
}

@available(iOS 16.0, *)
#Preview("Non Gray Non") {
    ComparisonImage(
        selectedTag: "26.0",
        option: .init(toe: .unavailable, width: .tight, heel: .unavailable)
    )
}

@available(iOS 16.0, *)
#Preview("Fit Fit Fit") {
    ComparisonImage(
        selectedTag: "26.0",
        option: .init(toe: .fit, width: .fit, heel: .fit)
    )
}

@available(iOS 16.0, *)
#Preview("Gray Fit Fit") {
    ComparisonImage(
        selectedTag: "26.0",
        option: .init(toe: .tight, width: .fit, heel: .fit)
    )
}

@available(iOS 16.0, *)
#Preview("Fit Gray Fit") {
    ComparisonImage(
        selectedTag: "26.0",
        option: .init(toe: .fit, width: .slightlytight, heel: .fit)
    )
}

@available(iOS 16.0, *)
#Preview("Gray Gray Fit") {
    ComparisonImage(
        selectedTag: "26.0",
        option: .init(toe: .slightlytight, width: .slightlyloose, heel: .fit)
    )
}

@available(iOS 16.0, *)
#Preview("Fit Fit Gray") {
    ComparisonImage(
        selectedTag: "26.0",
        option: .init(toe: .fit, width: .fit, heel: .tight)
    )
}

@available(iOS 16.0, *)
#Preview("Gray Fit Gray") {
    ComparisonImage(
        selectedTag: "26.0",
        option: .init(toe: .slightlyloose, width: .fit, heel: .slightlytight)
    )
}

@available(iOS 16.0, *)
#Preview("Fit Gray Gray") {
    ComparisonImage(
        selectedTag: "26.0",
        option: .init(toe: .fit, width: .loose, heel: .slightlyloose)
    )
}

@available(iOS 16.0, *)
#Preview("Gray Gray Gray") {
    ComparisonImage(
        selectedTag: "26.0",
        option: .init(toe: .loose, width: .tight, heel: .loose)
    )
}
