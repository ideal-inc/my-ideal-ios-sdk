import SwiftUI

@available(iOS 16.0, *)
struct FitBrandSelection: View {
    @Binding var searchKeyword: String
    var isLoading: Bool
    var hasError: Bool
    var brands: [ItemOption]
    var backButtonAction: () -> Void

    var body: some View {
        SheetContent {
            Text("登録する商品の\nブランドを教えてください")
                .style(.headingM)
                .foregroundStyle(.semantic.text.primary)
                .padding(.vertical, .no3)
                .multilineTextAlignment(.center)

            if isLoading {
                LoadingAnimation()
            } else if hasError {
                ErrorMessage(py: .l)
            } else {
                VStack(alignment: .leading, spacing: .no3) {
                    Text("\(brands.count)ブランド")
                        .style(.spanSRegular)
                        .foregroundStyle(.semantic.text.lighten)
                        .padding(.horizontal, .no2)

                    TextInput(placeholder: "ブランド名", text: $searchKeyword)
                        .padding(.horizontal, .no2)

                    VStack(spacing: 0) {
                        ForEach(brands) { brand in
                            SelectableListWithText(
                                title: brand.enName,
                                text: brand.jpName,
                                isChecked: false,
                                action: brand.action
                            )
                        }
                    }
                }
                .padding(.top, .no2)
            }
        }

        PageFooter(left: {
            Button(action: backButtonAction) {
                Text("戻る")
                    .style(.buttonM)
                    .foregroundStyle(.semantic.text.primary)
            }
        }, right: {
            EmptyView()
        })
    }
}

@available(iOS 16.0, *)
extension FitBrandSelection {
    struct ItemOption: Identifiable {
        var id = UUID()
        var enName: String
        var jpName: String
        var action: () -> Void
    }
}

@available(iOS 16.0, *)
private let fitBrandSelectionPreviewBrands: [FitBrandSelection.ItemOption] = [
    .init(enName: "23KU", jpName: "23区", action: {}),
    .init(enName: "by ashinagaojisan", jpName: "by あしながおじさん", action: {}),
    .init(enName: "ENashinagaojisan", jpName: "ENあしながおじさん", action: {}),
    .init(enName: "EVOL", jpName: "EVOL", action: {}),
    .init(enName: "ICB", jpName: "ICB", action: {}),
]

@available(iOS 16.0, *)
#Preview {
    FitBrandSelection(
        searchKeyword: .constant(""),
        isLoading: false,
        hasError: false,
        brands: fitBrandSelectionPreviewBrands,
        backButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("With Search Keyword") {
    FitBrandSelection(
        searchKeyword: .constant("ナイキ"),
        isLoading: false,
        hasError: false,
        brands: fitBrandSelectionPreviewBrands,
        backButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("Loading") {
    FitBrandSelection(
        searchKeyword: .constant(""),
        isLoading: true,
        hasError: false,
        brands: fitBrandSelectionPreviewBrands,
        backButtonAction: {}
    )
}

@available(iOS 16.0, *)
#Preview("With Error") {
    FitBrandSelection(
        searchKeyword: .constant(""),
        isLoading: false,
        hasError: true,
        brands: fitBrandSelectionPreviewBrands,
        backButtonAction: {}
    )
}
