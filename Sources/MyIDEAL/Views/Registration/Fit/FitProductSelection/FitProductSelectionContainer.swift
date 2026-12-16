import SwiftUI

@available(iOS 16.0, *)
struct FitProductSelectionContainer: View {
    @EnvironmentObject private var errorHandler: ErrorHandler
    @EnvironmentObject private var registrationSheet: RegistrationSheet
    @ObservedObject var searchFilterForm: SearchFilterForm
    @StateObject private var searchFilterSheet = SearchFilterSheet()
    @State private var isLoading: Bool = false
    @State private var resultCount: Int?
    @State private var items: [FitProductSelection.ItemOption] = []
    @State private var loadingCount: Int = 0 {
        didSet {
            isLoading = loadingCount > 0
        }
    }

    var isAnIdeal: Bool
    var elasticsearch: any ElasticsearchProtocol.Type = Elasticsearch.self

    var body: some View {
        FitProductSelection(
            isLoading: isLoading,
            hasError: errorHandler.hasError,
            items: items,
            resultCount: resultCount,
            productItemAction: { productId, color in
                registrationSheet.navigate(to: .fit(.confirmation(productId: productId, color: color)))
            },
            filterButtonAction: searchFilterSheet.open,
            backButtonAction: registrationSheet.back,
            onScrollEnd: {
                do {
                    let result = try await FitProductSelectionContainerSub.query(
                        form: searchFilterForm,
                        isAnIdeal: isAnIdeal,
                        elasticsearch: elasticsearch
                    )
                    resultCount = result.0
                    items += result.1
                } catch {
                    errorHandler.handle(error)
                }
            }
        )
        .sheet(isPresented: $searchFilterSheet.isPresented, onDismiss: searchFilterSheet.resetPath) {
            SearchFilterContainer(
                form: searchFilterForm,
                isLoading: isLoading,
                resultCount: resultCount,
                isAnIdeal: isAnIdeal
            )
        }
        .environmentObject(searchFilterSheet)
        .task(id: searchFilterForm.id) {
            do {
                loadingCount += 1
                defer {
                    loadingCount -= 1
                }

                FitProductSelectionContainerSub.reset()
                let result = try await FitProductSelectionContainerSub.query(
                    form: searchFilterForm,
                    isAnIdeal: isAnIdeal,
                    elasticsearch: elasticsearch
                )
                resultCount = result.0
                items = result.1
            } catch {
                errorHandler.handle(error)
            }
        }
    }
}
