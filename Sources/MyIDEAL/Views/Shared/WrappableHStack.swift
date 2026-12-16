import SwiftUI

/// CSS の flex-wrap 相当の UI を実現するためのビュー。
struct WrappableHStack<Options: RandomAccessCollection, Content: View>: View where Options.Element: Identifiable {
    var alignment: HorizontalAlignment
    var horizontalSpacing: CGFloat
    var verticalSpacing: CGFloat
    var options: Options
    var content: (Options.Element) -> Content

    @State private var availableWidth: CGFloat = 0
    @State private var elementWidths: [Options.Element.ID: CGFloat] = [:]

    init(
        alignment: HorizontalAlignment = .leading,
        horizontalSpacing: CGFloat = 0,
        verticalSpacing: CGFloat = 0,
        options: Options,
        @ViewBuilder content: @escaping (Options.Element) -> Content
    ) {
        self.alignment = alignment
        self.horizontalSpacing = horizontalSpacing
        self.verticalSpacing = verticalSpacing
        self.options = options
        self.content = content
    }

    var body: some View {
        ZStack(alignment: Alignment(horizontal: alignment, vertical: .top)) {
            // NOTE: 利用可能な水平方向の領域を取得
            Color.clear
                .frame(height: 1)
                .readSize { availableWidth = $0.width }

            if availableWidth != 0 {
                VStack(alignment: alignment, spacing: verticalSpacing) {
                    ForEach(computeRows()) { row in
                        HStack(spacing: horizontalSpacing) {
                            ForEach(row.options) { option in
                                content(option)
                                    // NOTE: 各要素のサイズを取得
                                    .fixedSize()
                                    .readSize { elementWidths[option.id] = $0.width }
                            }
                        }
                    }
                }
            }
        }
    }
}

extension WrappableHStack {
    struct Row: Identifiable {
        var id = UUID()
        var options: [Options.Element]
    }

    private func computeRows() -> [Row] {
        var rows: [Row] = [Row(options: [])]
        var currentRow = 0
        var remainingWidth = availableWidth

        for option in options {
            // NOTE: 最初は各要素のサイズが取得できてない状態で computeRows() が呼ばれるので、
            // 各要素の幅が最大（availableWidth）であると仮定して進める。
            let elementWidth = elementWidths[option.id, default: availableWidth]
            let requiredWidth = elementWidth + (rows[currentRow].options.isEmpty ? 0 : horizontalSpacing)

            if requiredWidth <= remainingWidth {
                rows[currentRow].options.append(option)
                remainingWidth -= requiredWidth
            } else {
                rows.append(Row(options: [option]))
                currentRow += 1
                remainingWidth = availableWidth - elementWidth
            }
        }

        return rows
    }
}

private struct WrappableHStackPreviewItem: Identifiable {
    let id = UUID()
    let text: String
}

#Preview {
    WrappableHStack(
        horizontalSpacing: 8,
        verticalSpacing: 8,
        options: [
            WrappableHStackPreviewItem(text: "ナイキ"),
            WrappableHStackPreviewItem(text: "アディダス"),
            WrappableHStackPreviewItem(text: "ニューバランス"),
            WrappableHStackPreviewItem(text: "コンバース"),
            WrappableHStackPreviewItem(text: "アシックス"),
        ],
        content: { option in
            Text(option.text)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(Color.gray.opacity(0.2))
        }
    )
    .padding(16)
}
