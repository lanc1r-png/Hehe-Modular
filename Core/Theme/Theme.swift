import SwiftUI

enum Theme {
    static let defaultAccentHex = "A87AFF"
    private static var cachedHex = ""
    private static var cachedColor = Color(hex: defaultAccentHex)
    private static var cachedSecondary = Color(hex: defaultAccentHex)
    private static var dirty = true
    private static let observer: NSObjectProtocol = NotificationCenter.default.addObserver(
        forName: UserDefaults.didChangeNotification, object: nil, queue: .main) { _ in Theme.dirty = true }

    private static func shifted(_ hex: String) -> Color {
        var h: CGFloat = 0, s: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
        UIColor(Color(hex: hex)).getHue(&h, saturation: &s, brightness: &b, alpha: &a)
        let nh = (h + 0.07).truncatingRemainder(dividingBy: 1)
        return Color(hue: Double(nh), saturation: Double(s), brightness: Double(b))
    }

    private static func refresh() {
        _ = observer
        guard dirty else { return }
        dirty = false
        let hex = UserDefaults.standard.string(forKey: "accent.hex") ?? defaultAccentHex
        if hex != cachedHex {
            cachedHex = hex
            cachedColor = Color(hex: hex)
            cachedSecondary = shifted(hex)
            rebuildPalette(UIColor(Color(hex: hex)))
        }
    }

    static func mix(_ a: UIColor, _ b: UIColor, _ t: CGFloat) -> UIColor {
        var r1: CGFloat = 0, g1: CGFloat = 0, b1: CGFloat = 0, a1: CGFloat = 0
        var r2: CGFloat = 0, g2: CGFloat = 0, b2: CGFloat = 0, a2: CGFloat = 0
        a.getRed(&r1, green: &g1, blue: &b1, alpha: &a1)
        b.getRed(&r2, green: &g2, blue: &b2, alpha: &a2)
        return UIColor(red: r1 + (r2 - r1) * t, green: g1 + (g2 - g1) * t, blue: b1 + (b2 - b1) * t, alpha: 1)
    }

    private static var cachedBase = Color(uiColor: .systemBackground)
    private static var cachedCard = Color(uiColor: UIColor { $0.userInterfaceStyle == .dark
        ? UIColor(white: 1, alpha: 0.08) : UIColor(white: 0, alpha: 0.06) })
    private static var cachedChip = Color(uiColor: UIColor { $0.userInterfaceStyle == .dark
        ? UIColor(white: 1, alpha: 0.10) : UIColor(white: 0, alpha: 0.08) })
    private(set) static var mutedUI: UIColor = .secondaryLabel

    private static func rebuildPalette(_ acc: UIColor) {
        let lightBase = mix(.white, acc, 0.05)
        let darkBase = mix(UIColor(red: 0.04, green: 0.035, blue: 0.06, alpha: 1), acc, 0.07)
        cachedBase = Color(uiColor: UIColor { $0.userInterfaceStyle == .dark ? darkBase : lightBase })
        let lightCard = acc.withAlphaComponent(0.07)
        cachedCard = Color(uiColor: UIColor { $0.userInterfaceStyle == .dark ? UIColor(white: 1, alpha: 0.08) : lightCard })
        let lightChip = acc.withAlphaComponent(0.11)
        cachedChip = Color(uiColor: UIColor { $0.userInterfaceStyle == .dark ? UIColor(white: 1, alpha: 0.10) : lightChip })
        let lightMuted = mix(UIColor(white: 0.45, alpha: 1), acc, 0.25)
        mutedUI = UIColor { $0.userInterfaceStyle == .dark ? UIColor(white: 1, alpha: 0.55) : lightMuted }
    }

    static var accent2: Color { refresh(); return cachedSecondary }
    static var card: Color { refresh(); return cachedCard }
    static var chip: Color { refresh(); return cachedChip }
    static var base: Color { refresh(); return cachedBase }
    static var muted: Color { refresh(); return Color(uiColor: mutedUI) }
    static var accent: Color { refresh(); return cachedColor }
}
