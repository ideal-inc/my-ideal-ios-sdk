import SwiftUI

@available(iOS 16.0, *)
struct Recommendation: View {
    var status: Status
    var isLoading: Bool
    var hasError: Bool
    var comparison: Comparison?
    var openModalButtonAction: () -> Void

    var body: some View {
        Card(
            title: "お客様と同じ靴を購入した人のデータをもとに算出したおすすめサイズ",
            footerLink: { CommonFooterLink() },
            content: {
                VStack(spacing: .no2p5) {
                    if isLoading {
                        LoadingAnimation()
                    } else if hasError {
                        ErrorMessage(py: .m)
                    } else {
                        // MARK: おすすめサイズ

                        HStack(spacing: 0) {
                            switch status {
                            case let .recommended(sizeName):
                                Text(sizeName)
                                    .style(.spanXlBold)
                                    .foregroundStyle(.semantic.text.primary)
                                    .lineLimit(2)
                                    .frame(maxWidth: .infinity, alignment: .center)
                            case .unrecommendable:
                                Text("登録いただいているサイズは\nおすすめサイズに対応しておりません")
                                    .style(.spanMBold)
                                    .foregroundStyle(.semantic.text.primary)
                                    .multilineTextAlignment(.center)
                                    .frame(maxWidth: .infinity, alignment: .center)
                            case .noVariant:
                                Text("あなたにおすすめのサイズの\n取り扱いがありません")
                                    .style(.spanMBold)
                                    .foregroundStyle(.semantic.text.primary)
                                    .multilineTextAlignment(.center)
                                    .frame(maxWidth: .infinity, alignment: .center)
                            }
                        }
                        .padding(.no2)
                        .background(.primitive.black.no100)
                        .clipShape(RoundedRectangle(cornerRadius: 6))

                        // MARK: 比較図

                        if let comparison {
                            VStack(spacing: .no2) {
                                comparison.tabs
                                comparison.image
                            }
                        }
                    }

                    // MARK: ボタン

                    HStack(spacing: 0) {
                        Chip(
                            variant: .outlined,
                            color: .primary,
                            size: .l,
                            text: "登録情報を確認する",
                            action: openModalButtonAction
                        ).frame(alignment: .center)
                    }
                }
            }
        )
    }
}

@available(iOS 16.0, *)
extension Recommendation {
    enum Status {
        case recommended(sizeName: String)
        case unrecommendable
        case noVariant
    }

    struct Comparison {
        var tabs: SizeCandidateTabs
        var image: ComparisonImage
    }
}

@available(iOS 16.0, *)
#Preview {
    Recommendation(
        status: .recommended(sizeName: "23.5"),
        isLoading: false,
        hasError: false,
        comparison: .init(
            tabs: SizeCandidateTabs(
                candidates: [
                    .init(name: "23.0", tag: "23.0"),
                    .init(name: "23.5", tag: "23.5"),
                    .init(name: "24.0", tag: "24.0"),
                ],
                selectedTag: .constant("23.0")
            ),
            image: ComparisonImage(
                selectedTag: "23.0",
                option: .init(toe: .fit, width: .fit, heel: .fit)
            )
        ),
        openModalButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("With Too Long Size Name") {
    Recommendation(
        status: .recommended(sizeName: String(repeating: "あ", count: 100)),
        isLoading: false,
        hasError: false,
        comparison: .init(
            tabs: SizeCandidateTabs(
                candidates: [
                    .init(name: "23.0", tag: "23.0"),
                    .init(name: "23.5", tag: "23.5"),
                ],
                selectedTag: .constant("23.0")
            ),
            image: ComparisonImage(
                selectedTag: "23.0",
                option: .init(toe: .fit, width: .fit, heel: .fit)
            )
        ),
        openModalButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Without Comparison") {
    Recommendation(
        status: .recommended(sizeName: "23.5"),
        isLoading: false,
        hasError: false,
        comparison: nil,
        openModalButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("No Variant") {
    Recommendation(
        status: .noVariant,
        isLoading: false,
        hasError: false,
        comparison: nil,
        openModalButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Unrecommendable") {
    Recommendation(
        status: .unrecommendable,
        isLoading: false,
        hasError: false,
        comparison: nil,
        openModalButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Loading") {
    Recommendation(
        status: .recommended(sizeName: "23.5"),
        isLoading: true,
        hasError: false,
        comparison: .init(
            tabs: SizeCandidateTabs(
                candidates: [
                    .init(name: "23.0", tag: "23.0"),
                    .init(name: "23.5", tag: "23.5"),
                    .init(name: "24.0", tag: "24.0"),
                ],
                selectedTag: .constant("23.0")
            ),
            image: ComparisonImage(
                selectedTag: "23.0",
                option: .init(toe: .fit, width: .fit, heel: .fit)
            )
        ),
        openModalButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("With Error") {
    Recommendation(
        status: .recommended(sizeName: "23.5"),
        isLoading: false,
        hasError: true,
        comparison: .init(
            tabs: SizeCandidateTabs(
                candidates: [
                    .init(name: "23.0", tag: "23.0"),
                    .init(name: "23.5", tag: "23.5"),
                    .init(name: "24.0", tag: "24.0"),
                ],
                selectedTag: .constant("23.0")
            ),
            image: ComparisonImage(
                selectedTag: "23.0",
                option: .init(toe: .fit, width: .fit, heel: .fit)
            )
        ),
        openModalButtonAction: {}
    )
}
