import SwiftUI

@available(iOS 16.0, *)
struct SelectInput<T: Hashable>: View {
    var options: [Option]
    @Binding var value: T?
    var action: (() -> Void)?

    var body: some View {
        let selectedLabel = value.flatMap { value in
            options.first(where: { option in option.value == value })?.label
        }

        Menu {
            ForEach(options, id: \.self) { option in
                Button(option.label, action: {
                    value = option.value
                    if let action {
                        action()
                    }
                })
            }
        } label: {
            HStack(spacing: 0) {
                if let selectedLabel {
                    Text(selectedLabel)
                        .style(.buttonL)
                        .foregroundStyle(.semantic.text.primary)
                        .lineLimit(1)
                        .accessibilityHidden(true)
                }

                Spacer(minLength: .no1)

                Image(decorative: "expandMoreOutlined", bundle: .assets)
                    .resizable().scaledToFit()
                    .frame(height: 24)
            }
            .padding(.vertical, .no1p5)
            .padding(.trailing, .no1)
            .padding(.leading, .no3)
            .background(.semantic.background.primary)
            .roundedBorder(cornerRadius: .no0p5, borderWidth: 1, borderColor: .semantic.border.base)
        }
        .accessibilityValue(selectedLabel ?? "未選択")
    }
}

@available(iOS 16.0, *)
extension SelectInput {
    struct Option: Hashable {
        var label: String
        var value: T
    }
}

@available(iOS 16.0, *)
#Preview {
    SelectInput(
        options: [
            .init(label: "24.0 cm", value: "24.0"),
            .init(label: "24.5 cm", value: "24.5"),
        ],
        value: .constant(nil)
    )
}

@available(iOS 16.0, *)
#Preview("With Value") {
    SelectInput(
        options: [
            .init(label: "24.0 cm", value: "24.0"),
            .init(label: "24.5 cm", value: "24.5"),
        ],
        value: .constant("24.0")
    )
}

@available(iOS 16.0, *)
#Preview("With Too Long Value") {
    SelectInput(
        options: [
            .init(label: "とても長いサイズ名のダミーテキストですとても長いサイズ名のダミーテキストです", value: "long"),
        ],
        value: .constant("long")
    )
}
