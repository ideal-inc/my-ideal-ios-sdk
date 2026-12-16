import SwiftUI

@available(iOS 16.0, *)
struct FitCategorySelectionContainer: View {
    @EnvironmentObject private var errorHandler: ErrorHandler
    @EnvironmentObject private var registrationSheet: RegistrationSheet
    @ObservedObject var form: FitForm
    @State private var isLoading: Bool = false
    @State private var listItems: [FitCategorySelection.ItemOption] = []
    var popularBrandsByCategory: any PopularBrandsByCategoryProtocol.Type = PopularBrandsByCategory.self

    var body: some View {
        FitCategorySelection(
            isLoading: isLoading,
            hasError: errorHandler.hasError,
            listItems: listItems,
            backButtonAction: registrationSheet.back
        )
        .task {
            do {
                isLoading = true
                defer {
                    isLoading = false
                }

                let popularBrandsByCategories = try await popularBrandsByCategory.getList()
                listItems = try popularBrandsByCategories.compactMap { popularBrandsByCategory in
                    let category = try FitForm.Category
                        .from(displayName: popularBrandsByCategory.category)

                    var chipOptions = popularBrandsByCategory.brands.map { brand in
                        FitCategorySelectionList.ChipOption(text: brand.displayName, action: {
                            form.category = category
                            form.brand = FitForm.Brand(
                                displayName: brand.displayName,
                                brandNames: Set(brand.brandNames)
                            )
                            registrationSheet.navigate(to: .fit(.sizeSelection))
                        })
                    }
                    chipOptions.append(
                        .init(
                            text: "他のブランドを探す",
                            iconName: "chevronRightOutlined",
                            action: {
                                form.category = category
                                registrationSheet.navigate(to: .fit(.brandSelection))
                            }
                        )
                    )

                    return FitCategorySelection.ItemOption(
                        category: category,
                        chipOptions: chipOptions
                    )
                }
            } catch {
                errorHandler.handle(error)
            }
        }
    }
}
