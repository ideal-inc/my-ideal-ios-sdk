import SwiftUI

@available(iOS 16.0, *)
struct SizeCandidateTabs: View {
    var candidates: [ShoeSize]
    @Binding var selectedTag: String?

    var body: some View {
        HStack(spacing: 0) {
            ForEach(candidates, id: \.self) { candidate in
                Button(action: { selectedTag = candidate.tag }, label: {
                    Text(candidate.name)
                        .style(.spanMRegular)
                        .foregroundStyle(.semantic.text.primary)
                        .lineLimit(2)
                        .frame(maxWidth: .infinity)
                })
                .padding(.no1)
                .background(selectedTag == candidate.tag ? .semantic.primary.contrast : .clear)
                .clipShape(RoundedRectangle(cornerRadius: 30))
                .shadow(
                    color: selectedTag == candidate.tag ? Color.rgb(red: 0, green: 0, blue: 0, opacity: 0.1) : .clear,
                    radius: 4,
                    x: 0,
                    y: 0
                )
                .accessibilityAddTraits(selectedTag == candidate.tag ? [.isSelected] : [])
            }
        }
        .padding(.horizontal, .no2p5)
        .padding(.vertical, .no0p5)
        .background(.primitive.black.no100)
        .clipShape(RoundedRectangle(cornerRadius: 40))
    }
}

@available(iOS 16.0, *)
extension SizeCandidateTabs {
    struct ShoeSize: Hashable {
        var name: String
        var tag: String
    }
}

@available(iOS 16.0, *)
#Preview {
    SizeCandidateTabs(
        candidates: [
            .init(name: "23.0", tag: "23.0"),
            .init(name: "23.5", tag: "23.5"),
            .init(name: "24.0", tag: "24.0"),
        ],
        selectedTag: .constant(nil)
    )
}

@available(iOS 16.0, *)
#Preview("Selected") {
    SizeCandidateTabs(
        candidates: [
            .init(name: "23.0", tag: "23.0"),
            .init(name: "23.5", tag: "23.5"),
            .init(name: "24.0", tag: "24.0"),
        ],
        selectedTag: .constant("23.0")
    )
}

@available(iOS 16.0, *)
#Preview("Selected With Too Long String") {
    SizeCandidateTabs(
        candidates: [
            .init(name: String(repeating: "あ", count: 30), tag: "a"),
            .init(name: String(repeating: "い", count: 30), tag: "b"),
            .init(name: String(repeating: "う", count: 30), tag: "c"),
        ],
        selectedTag: .constant("b")
    )
}

@available(iOS 16.0, *)
#Preview("Selected With Two Candidates") {
    SizeCandidateTabs(
        candidates: [
            .init(name: "23.0", tag: "23.0"),
            .init(name: "23.5", tag: "23.5"),
        ],
        selectedTag: .constant("23.0")
    )
}

@available(iOS 16.0, *)
#Preview("Selected With Single Candidates") {
    SizeCandidateTabs(
        candidates: [
            .init(name: "23.0", tag: "23.0"),
        ],
        selectedTag: .constant("23.0")
    )
}
