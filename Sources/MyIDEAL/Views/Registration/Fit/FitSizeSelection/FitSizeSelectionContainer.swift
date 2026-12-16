import SwiftUI

@available(iOS 16.0, *)
extension FitSizeSelectionContainer {
    static func isAnIdealBrand(_ brandNames: Set<String>) -> Bool {
        brandNames.count == 1 && brandNames.first == "アンイデアル(An ideal)"
    }

    static func shouldResetSearchFilterForm(
        _ searchFilterForm: SearchFilterForm,
        category: FitForm.Category,
        brandNames: Set<String>,
        size: FitForm.Size,
        width: FitForm.Width
    ) -> Bool {
        let isCategoryUnchanged = searchFilterForm.categories.count == 1 &&
            searchFilterForm.categories.first == category.searchFilterFormCategory
        let isBrandNamesUnchanged = searchFilterForm.brandNames == brandNames
        let isSizesUnchanged = searchFilterForm.sizes.count == 1 &&
            searchFilterForm.sizes.first == size
        let isWidthsUnchanged = searchFilterForm.widths.count == 1 &&
            searchFilterForm.widths.first == width

        return !(isCategoryUnchanged && isBrandNamesUnchanged && isSizesUnchanged && isWidthsUnchanged)
    }
}

@available(iOS 16.0, *)
struct FitSizeSelectionContainer: View {
    @EnvironmentObject private var errorHandler: ErrorHandler
    @EnvironmentObject private var registrationSheet: RegistrationSheet
    @ObservedObject var fitForm: FitForm
    @ObservedObject var searchFilterForm: SearchFilterForm

    var body: some View {
        FitSizeSelection(
            form: fitForm,
            hasError: errorHandler.hasError,
            isAnIdeal: isAnIdeal,
            backButtonAction: registrationSheet.back,
            changeButtonAction: {
                registrationSheet.navigate(to: .fit(.categorySelection))
            },
            nextButtonAction: {
                do {
                    try updateSearchFilterForm()
                    registrationSheet.navigate(to: .fit(.productSelection(isAnIdeal: isAnIdeal)))
                } catch {
                    errorHandler.handle(error)
                }
            }
        )
    }

    private var isAnIdeal: Bool {
        guard let brand = fitForm.brand else { return false }
        return FitSizeSelectionContainer.isAnIdealBrand(brand.brandNames)
    }

    /// SearchFilterForm を更新する関数。
    /// 検索・絞り込みシートで検索条件を指定した後にサイズ選択ページに戻った時に、
    /// カテゴリやサイズを変更していない場合は検索条件を維持する。
    /// 靴が存在しない検索条件になることを防ぐため、変更した場合は検索条件をリセットする。
    private func updateSearchFilterForm() throws {
        guard let category = fitForm.category,
              let brand = fitForm.brand,
              let size = fitForm.size,
              let width = fitForm.width else {
            throw CommonError.unexpectedCondition("fitForm のプロパティが nil です。")
        }

        guard FitSizeSelectionContainer.shouldResetSearchFilterForm(
            searchFilterForm,
            category: category,
            brandNames: brand.brandNames,
            size: size,
            width: width
        ) else { return }

        searchFilterForm.clear()
        searchFilterForm.categories = [category.searchFilterFormCategory]
        searchFilterForm.brandNames = brand.brandNames
        searchFilterForm.sizes = [size]
        searchFilterForm.widths = [width]
    }
}
