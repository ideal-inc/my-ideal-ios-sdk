import SwiftUI

@available(iOS 16.0, *)
struct FitCategorySelectionList: View {
    var category: FitForm.Category
    var chipOptions: [ChipOption]

    @State private var isOpen: Bool = false

    var body: some View {
        VStack(spacing: 0) {
            BasicListWithImage(
                title: category.label,
                iconName: isOpen ? "arrowUpOutlined" : "arrowDownOutlined",
                action: {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        isOpen.toggle()
                    }
                },
                content: {
                    Image(decorative: category.image, bundle: .assets)
                        .resizable().scaledToFit()
                        .frame(height: 30)
                }
            )

            if isOpen {
                VStack(alignment: .leading, spacing: .no3) {
                    Text("よく選ばれているブランド")
                        .style(.spanSRegular)
                        .foregroundStyle(.semantic.text.primary)

                    WrappableHStack(
                        horizontalSpacing: .no1p5,
                        verticalSpacing: .no2,
                        options: chipOptions,
                        content: { option in
                            Chip(
                                variant: .outlined,
                                color: .secondary,
                                size: .l,
                                text: option.text,
                                iconName: option.iconName,
                                action: option.action
                            )
                        }
                    )
                }
                .padding(.horizontal, .no2)
                .padding(.vertical, .no3)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(.semantic.background.lighten)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

@available(iOS 16.0, *)
extension FitCategorySelectionList {
    struct ChipOption: Identifiable {
        var id = UUID()
        var text: String
        var iconName: String?
        var action: () -> Void
    }
}

@available(iOS 16.0, *)
#Preview {
    FitCategorySelectionList(
        category: .pump,
        chipOptions: []
    )
}
