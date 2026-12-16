import SwiftUI

extension String {
    static func insertBreak(_ words: [String]) -> Self {
        words.map { word in
            word.map { String($0) }.joined(separator: "\u{2060}")
        }.joined(separator: "\u{200B}")
    }
}
