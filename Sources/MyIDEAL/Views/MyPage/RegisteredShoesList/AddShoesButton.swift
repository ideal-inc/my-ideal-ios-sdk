import SwiftUI

@available(iOS 16.0, *)
struct AddShoesButton: View {
    var action: () -> Void

    var body: some View {
        Button(action: action, label: {
            HStack(spacing: .no0p5) {
                Image(decorative: "addOutlined", bundle: .assets)
                    .resizable().scaledToFit()
                    .frame(height: 20)

                Text("シューズを追加")
                    .style(.buttonM)
                    .foregroundStyle(.semantic.text.contrast)
            }
            .frame(height: .buttonM)
            .padding(.trailing, .no2p5)
            .padding(.leading, .no2)
            .background(.semantic.primary.base)
            .clipShape(RoundedRectangle(cornerRadius: 26))
            .shadow(color: Color.rgb(red: 0, green: 0, blue: 0, opacity: 0.2), radius: 16, x: 0, y: 4)
        })
    }
}

@available(iOS 16.0, *)
#Preview {
    AddShoesButton(action: {})
}
