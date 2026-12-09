import SwiftUI

enum Theme {
    static let defaultAccentHex = "A87AFF"
    private static var cachedHex = ""
    private static var cachedColor = Color(red: 0.66, green: 0.48, blue: 1.0)
    private static var cachedSecondary = Color(red: 0.66, green: 0.48, blue: 1.0)
    private static var dirty = true

    static var accent: Color { cachedColor }
    static var base: Color { Color(uiColor: .systemBackground) }
    static var card: Color { Color(uiColor: .secondarySystemBackground) }
    static var chip: Color { Color(uiColor: .tertiarySystemBackground) }
    static var muted: Color { .secondary }
}
