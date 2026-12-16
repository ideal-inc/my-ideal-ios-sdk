import SwiftUI

@available(iOS 16.0, *)
struct SearchFilterContainer: View {
    @EnvironmentObject private var searchFilterSheet: SearchFilterSheet
    @ObservedObject var form: SearchFilterForm
    var isLoading: Bool
    var resultCount: Int?
    var isAnIdeal: Bool

    var body: some View {
        VStack(spacing: .no3) {
            SearchFilterHeader(
                title: searchFilterSheet.path.last?.title ?? "絞り込み",
                shouldDisplayChevronLeftButton: searchFilterSheet.canBack,
                chevronLeftButtonAction: searchFilterSheet.back
            )

            NavigationStack(path: $searchFilterSheet.path) {
                SearchFilterTopContainer(
                    form: form,
                    isLoading: isLoading,
                    resultCount: resultCount,
                    isAnIdeal: isAnIdeal
                )
                .interactiveDismissDisabled()
                .navigationDestination(for: SearchFilterSheet.Path.self) { path in
                    switch path {
                    case .sex:
                        SexFilterContainer(form: form, isLoading: isLoading, resultCount: resultCount)
                            .navigationBarBackButtonHidden()
                    case .size:
                        SizeFilterContainer(form: form, isLoading: isLoading, resultCount: resultCount)
                            .navigationBarBackButtonHidden()
                    case .category:
                        CategoryFilterContainer(form: form, isLoading: isLoading, resultCount: resultCount)
                            .navigationBarBackButtonHidden()
                    case .brand:
                        BrandFilterContainer(form: form, isLoading: isLoading, resultCount: resultCount)
                            .navigationBarBackButtonHidden()
                    case .heel:
                        HeelHeightFilterContainer(form: form, isLoading: isLoading, resultCount: resultCount)
                            .navigationBarBackButtonHidden()
                    case .color:
                        ColorFilterContainer(form: form, isLoading: isLoading, resultCount: resultCount)
                            .navigationBarBackButtonHidden()
                    case .toe:
                        ToeFilterContainer(form: form, isLoading: isLoading, resultCount: resultCount)
                            .navigationBarBackButtonHidden()
                    case .width:
                        WidthFilterContainer(form: form, isLoading: isLoading, resultCount: resultCount)
                            .navigationBarBackButtonHidden()
                    }
                }
            }
        }
        .presentationCornerRadiusIfAvailable(32)
    }
}
