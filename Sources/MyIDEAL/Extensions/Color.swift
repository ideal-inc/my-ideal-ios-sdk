import SwiftUI

extension Color {
    static func rgb(red: Double, green: Double, blue: Double, opacity: Double = 1) -> Color {
        self.init(red: red / 255, green: green / 255, blue: blue / 255, opacity: opacity)
    }
}
