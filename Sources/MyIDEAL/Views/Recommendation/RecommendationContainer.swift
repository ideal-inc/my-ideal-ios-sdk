import SwiftUI

@available(iOS 16.0, *)
struct RecommendationContainer: View {
    @EnvironmentObject private var ec: EC
    @EnvironmentObject private var errorHandler: ErrorHandler
    @EnvironmentObject private var account: Account
    @EnvironmentObject private var registrationSheet: RegistrationSheet
    @EnvironmentObject private var myPageSheet: MyPageSheet
    @State private var selectedTag: String?

    var body: some View {
        // NOTE: 親 View は recommendationStatus が非 nil のときのみ本 View を表示するが、
        //       状態遷移中の一時的な不整合に備え、ここでも nil を許容して安全に描画する。
        Group {
            if let recommendationStatus = account.recommendationStatus {
                Recommendation(
                    status: makeStatus(recommendationStatus),
                    isLoading: account.isLoading,
                    hasError: errorHandler.hasError,
                    comparison: makeComparison(recommendationStatus),
                    openModalButtonAction: myPageSheet.open
                )
            }
        }
        .onAppear {
            if case let .recommended(sizeRecommend) = account.recommendationStatus {
                selectedTag = sizeRecommend.recommendedSize?.tag
            }
        }
        // NOTE: 初期表示時（onAppear で selectedTag を設定したとき）とタブ切り替え時の
        //       両方をここで一元的に捕捉する。欠損があれば errorHandler に通知する。
        .onChange(of: selectedTag) { _ in
            reportMissingComparisonDataIfNeeded()
        }
    }

    /// 比較図が表示できる場合に、その文脈を返す関数。
    private func comparisonContext(
        _ recommendationStatus: Account.RecommendationStatus
    ) -> (selectedTag: String, sizeRecommend: SizeRecommend)? {
        guard let selectedTag,
              case let .recommended(sizeRecommend) = recommendationStatus,
              !sizeRecommend.shoeCompareSizeCandidates.isEmpty else {
            return nil
        }
        return (selectedTag, sizeRecommend)
    }

    private func makeStatus(_ recommendationStatus: Account.RecommendationStatus) -> Recommendation.Status {
        switch recommendationStatus {
        case let .recommended(sizeRecommend):
            if let recommendedSize = sizeRecommend.recommendedSize {
                .recommended(sizeName: recommendedSize.name)
            } else {
                .noVariant
            }
        case .unrecommendable:
            .unrecommendable
        }
    }

    private func makeComparison(_ recommendationStatus: Account.RecommendationStatus) -> Recommendation.Comparison? {
        guard let (selectedTag, sizeRecommend) = comparisonContext(recommendationStatus),
              let selectedOption = sizeRecommend.compareResults?[selectedTag] else {
            return nil
        }

        let sizeCandidates = sizeRecommend.shoeCompareSizeCandidates.map { candidate in
            SizeCandidateTabs.ShoeSize(name: candidate.name, tag: candidate.tag)
        }

        return Recommendation.Comparison(
            tabs: SizeCandidateTabs(
                candidates: sizeCandidates,
                selectedTag: $selectedTag
            ),
            image: ComparisonImage(
                selectedTag: selectedTag,
                option: ComparisonImage.Option(
                    toe: convertToToeComparison(selectedOption.toe),
                    width: convertToWidthComparison(selectedOption.width),
                    heel: convertToHeelComparison(selectedOption.heel)
                )
            )
        )
    }

    private func reportMissingComparisonDataIfNeeded() {
        guard let recommendationStatus = account.recommendationStatus,
              let (selectedTag, sizeRecommend) = comparisonContext(recommendationStatus),
              sizeRecommend.compareResults?[selectedTag] == nil else {
            return
        }

        errorHandler.handle(CommonError.unexpectedCondition(
            "比較データ(compareResults)に選択中のサイズ(\(selectedTag))が存在しません。"
        ))
    }
}

// NOTE: body 内で実行される関数群なので、throw できない。
// swiftlint:disable unrecoverable_error
@available(iOS 16.0, *)
extension RecommendationContainer {
    func convertToToeComparison(_ string: String?) -> ComparisonImage.ToeComparison {
        switch string {
        case nil: .unavailable
        case "small": .tight
        case "a_little_small": .slightlytight
        case "same": .fit
        case "a_little_large": .slightlyloose
        case "large": .loose
        default: preconditionFailure("string が想定外です。")
        }
    }

    func convertToWidthComparison(_ string: String) -> ComparisonImage.WidthComparison {
        switch string {
        case "small": .tight
        case "a_little_small": .slightlytight
        case "same": .fit
        case "a_little_large": .slightlyloose
        case "large": .loose
        default: preconditionFailure("string が想定外です。")
        }
    }

    func convertToHeelComparison(_ string: String?) -> ComparisonImage.HeelComparison {
        switch string {
        case nil: .unavailable
        case "small": .tight
        case "a_little_small": .slightlytight
        case "same": .fit
        case "a_little_large": .slightlyloose
        case "large": .loose
        default: preconditionFailure("string が想定外です。")
        }
    }
}

// swiftlint:enable unrecoverable_error
