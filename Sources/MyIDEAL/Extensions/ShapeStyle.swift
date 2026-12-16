import SwiftUI

struct SemanticColor {
    var primary = Primary()
    var secondary = Secondary()
    var text = Text()
    var link = Link()
    var border = Border()
    var background = Background()

    struct Primary {
        var base = Color.rgb(red: 60, green: 60, blue: 60)
        var darken = Color.rgb(red: 33, green: 33, blue: 33)
        var lighten = Color.rgb(red: 130, green: 130, blue: 130)
        var disabled = Color.rgb(red: 246, green: 246, blue: 246)
        var contrast = Color.rgb(red: 255, green: 255, blue: 255)
    }

    struct Secondary {
        var base = Color.rgb(red: 112, green: 168, blue: 220)
        var darken = Color.rgb(red: 62, green: 103, blue: 183)
        var lighten = Color.rgb(red: 195, green: 217, blue: 237)
        var disabled = Color.rgb(red: 225, green: 237, blue: 248)
    }

    struct Text {
        var primary = Color.rgb(red: 60, green: 60, blue: 60)
        var secondary = Color.rgb(red: 112, green: 168, blue: 220)
        var lighten = Color.rgb(red: 130, green: 130, blue: 130)
        var disabled = Color.rgb(red: 189, green: 189, blue: 189)
        var contrast = Color.rgb(red: 255, green: 255, blue: 255)
    }

    struct Link {
        var base = Color.rgb(red: 60, green: 128, blue: 217)
        var darken = Color.rgb(red: 32, green: 98, blue: 173)
        var lighten = Color.rgb(red: 74, green: 157, blue: 222)
    }

    struct Border {
        var base = Color.rgb(red: 189, green: 189, blue: 189)
        var darken = Color.rgb(red: 60, green: 60, blue: 60)
        var lighten = Color.rgb(red: 240, green: 240, blue: 240)
    }

    struct Background {
        var primary = Color.rgb(red: 255, green: 255, blue: 255)
        var secondary = Color.rgb(red: 240, green: 240, blue: 240)
        var darken = Color.rgb(red: 209, green: 209, blue: 209)
        var lighten = Color.rgb(red: 250, green: 250, blue: 250)
        var overlay = Color.rgb(red: 0, green: 0, blue: 0, opacity: 0.4)
    }
}

struct PrimitiveColor {
    var black = Black()
    var blue = Blue()

    struct Black {
        var no100 = Color.rgb(red: 246, green: 246, blue: 246)
        var no300 = Color.rgb(red: 231, green: 231, blue: 231)
    }

    struct Blue {
        var no50 = Color.rgb(red: 246, green: 249, blue: 251)
        var no700 = Color.rgb(red: 60, green: 128, blue: 217)
    }
}

extension ShapeStyle where Self == Color {
    static var semantic: SemanticColor {
        SemanticColor()
    }

    static var primitive: PrimitiveColor {
        PrimitiveColor()
    }
}
