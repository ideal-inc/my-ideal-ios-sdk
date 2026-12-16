import SwiftUI

@available(iOS 16.0, *)
struct BasicList: View {
    var text: String
    var action: (() -> Void)?
    var destination: URL?

    init(text: String, action: @escaping () -> Void) {
        self.text = text
        self.action = action
    }

    init(text: String, destination: URL) {
        self.text = text
        self.destination = destination
    }

    var body: some View {
        if let action {
            Button(action: action, label: { label })
            ListDivider()
        } else if let destination {
            Link(destination: destination, label: { label })
            ListDivider()
        }
    }

    private var label: some View {
        HStack(spacing: 0) {
            Text(text)
                .style(.spanMRegular)
                .foregroundStyle(.semantic.text.primary)

            Spacer(minLength: 0)

            Image(decorative: "chevronRightOutlined", bundle: .assets)
                .resizable().scaledToFit()
                .frame(height: .no3)
        }
        .padding(.no2)
        .background(.semantic.background.primary)
    }
}

@available(iOS 16.0, *)
#Preview {
    BasicList(text: "利用規約", action: {})
}
