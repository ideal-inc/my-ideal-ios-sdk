import SwiftUI

@available(iOS 16.0, *)
struct LabeledSelectInput<T: Hashable>: View {
    @Namespace private var labelNamespace
    var label: String
    var options: [SelectInput<T>.Option]
    @Binding var value: T?
    var action: (() -> Void)?

    var body: some View {
        HStack(spacing: 0) {
            Text(label)
                .style(.spanMBold)
                .foregroundStyle(.semantic.text.primary)
                .accessibilityLabeledPair(role: .label, id: "labeled", in: labelNamespace)

            Spacer(minLength: 0)

            SelectInput(options: options, value: $value, action: action)
                .frame(width: 245)
                .accessibilityLabeledPair(role: .content, id: "labeled", in: labelNamespace)
        }
    }
}

@available(iOS 16.0, *)
#Preview {
    LabeledSelectInput(
        label: "サイズ",
        options: [
            .init(label: "24.0 cm", value: "24.0"),
            .init(label: "24.5 cm", value: "24.5"),
        ],
        value: .constant(nil)
    )
}

@available(iOS 16.0, *)
#Preview("With Value") {
    LabeledSelectInput(
        label: "サイズ",
        options: [
            .init(label: "24.0 cm", value: "24.0"),
            .init(label: "24.5 cm", value: "24.5"),
        ],
        value: .constant("24.0")
    )
}
