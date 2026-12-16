import SwiftUI

@available(iOS 16.0, *)
struct SquareButton<Label: View>: View {
    var text: String?
    var label: Label?
    var action: () -> Void
    @Environment(\.isEnabled) private var isEnabled

    init(text: String, action: @escaping () -> Void) where Label == EmptyView {
        self.text = text
        self.action = action
    }

    init(action: @escaping () -> Void, @ViewBuilder label: () -> Label) {
        self.label = label()
        self.action = action
    }

    var body: some View {
        Button(action: action, label: {
            Group {
                if let text {
                    Text(text)
                        .style(.buttonM)
                } else if let label {
                    label
                } else {
                    // swiftlint:disable:next unrecoverable_error
                    preconditionFailure("text と label が存在しません。")
                }
            }
            .foregroundStyle(isEnabled ? .semantic.primary.contrast : .semantic.text.disabled)
            .frame(height: .buttonM)
            .padding(.horizontal, .no3)
            .background(isEnabled ? .semantic.primary.base : .semantic.primary.disabled)
            .clipShape(RoundedRectangle(cornerRadius: 4))
        })
        .buttonStyle(.plain)
    }
}

@available(iOS 16.0, *)
#Preview {
    SquareButton(text: "サイズを登録する", action: {})
}

@available(iOS 16.0, *)
#Preview("Disabled") {
    SquareButton(text: "サイズを登録する", action: {})
        .disabled(true)
}

@available(iOS 16.0, *)
#Preview("With Content") {
    SquareButton(action: {}, label: {
        Text("サイズを登録する")
            .style(.buttonM)
    })
}

@available(iOS 16.0, *)
#Preview("Disabled With Content") {
    SquareButton(action: {}, label: {
        Text("サイズを登録する")
            .style(.buttonM)
    })
    .disabled(true)
}
