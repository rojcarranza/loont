// Colour tokens from docs/ux/design-system/tokens/colors.css, light and dark.
// Semantic aliases only: screens never reach for a raw ramp value except
// where the design system itself names one (verdict icon, charts, hero).
import SwiftUI
import UIKit

// UIKit resolves dynamic colours on SwiftUI's render thread, so nothing here may be main-actor bound.
nonisolated extension Color {
    /// A colour with a light and a dark value, following the system appearance.
    init(light: UInt32, dark: UInt32) {
        self.init(uiColor: UIColor { traits in
            traits.userInterfaceStyle == .dark ? UIColor(hex: dark) : UIColor(hex: light)
        })
    }

    init(hex: UInt32) {
        self.init(uiColor: UIColor(hex: hex))
    }
}

nonisolated extension UIColor {
    convenience init(hex: UInt32) {
        self.init(
            red: CGFloat((hex >> 16) & 0xFF) / 255,
            green: CGFloat((hex >> 8) & 0xFF) / 255,
            blue: CGFloat(hex & 0xFF) / 255,
            alpha: 1
        )
    }
}

enum LoontColor {
    // Ramps the system names directly.
    static let cream0 = Color(hex: 0xFFFFFF)
    static let cream50 = Color(hex: 0xFBF7F1)
    static let cream100 = Color(hex: 0xF5EFE5)
    static let cream200 = Color(hex: 0xECE3D5)
    static let cream300 = Color(hex: 0xDDD2C1)
    static let ink900 = Color(hex: 0x1D2A24)
    static let ink700 = Color(hex: 0x3A4740)
    static let ink400 = Color(hex: 0x7C867F)
    static let leaf50 = Color(hex: 0xEBF5EE)
    static let leaf100 = Color(hex: 0xD4EBDC)
    static let leaf200 = Color(hex: 0xAEDABE)
    static let leaf300 = Color(hex: 0x7FC39A)
    static let leaf600 = Color(hex: 0x22744A)
    static let leaf700 = Color(hex: 0x1A5C3B)
    static let apricot300 = Color(hex: 0xFFC48F)
    static let apricot500 = Color(hex: 0xF08A3A)

    // Semantic aliases, light then dark.
    static let bgApp = Color(light: 0xFBF7F1, dark: 0x141A17)
    static let bgGrouped = Color(light: 0xF5EFE5, dark: 0x0F1412)
    static let surfaceCard = Color(light: 0xFFFFFF, dark: 0x1E2622)
    static let surfaceSunken = Color(light: 0xF5EFE5, dark: 0x18201C)
    static let surfacePressed = Color(light: 0xECE3D5, dark: 0x27312C)
    static let surfaceInverse = Color(light: 0x1D2A24, dark: 0xFBF7F1)

    static let textStrong = Color(light: 0x1D2A24, dark: 0xF5EFE5)
    static let textBody = Color(light: 0x3A4740, dark: 0xDCD5CA)
    static let textMuted = Color(light: 0x5E6A63, dark: 0xA9B0AA)
    static let textFaint = Color(light: 0x7C867F, dark: 0x858D87)
    static let textOnBrand = Color(light: 0xFFFFFF, dark: 0x1D2A24)
    static let textOnInverse = Color(light: 0xFBF7F1, dark: 0x1D2A24)
    static let textLink = Color(light: 0x22744A, dark: 0x7FC39A)

    static let borderHairline = Color(light: 0xECE3D5, dark: 0x2A332E)
    static let borderDefault = Color(light: 0xDDD2C1, dark: 0x36403A)
    static let borderStrong = Color(light: 0x1D2A24, dark: 0xF5EFE5)
    static let focusRing = Color(light: 0x2E8A5A, dark: 0x2E8A5A)

    static let brand = Color(light: 0x22744A, dark: 0x7FC39A)
    static let brandPressed = Color(light: 0x1A5C3B, dark: 0xAEDABE)
    static let brandSoft = Color(light: 0xEBF5EE, dark: 0x1C3327)
    static let brandSoftStrong = Color(light: 0xD4EBDC, dark: 0x22412F)
    /// Text on a brand-soft tile: leaf-700 in light, leaf-200 in dark.
    static let brandSoftText = Color(light: 0x1A5C3B, dark: 0xAEDABE)

    static let saving = Color(light: 0xA8530F, dark: 0xFFC48F)
    static let savingSoft = Color(light: 0xFFE6CF, dark: 0x3A2A1B)

    static let verdictYesBg = Color(light: 0xEBF5EE, dark: 0x1C3327)
    static let verdictYesBorder = Color(light: 0x22744A, dark: 0x7FC39A)
    static let verdictYesFg = Color(light: 0x1A5C3B, dark: 0xAEDABE)
    static let verdictNoBg = Color(light: 0xF5EFE5, dark: 0x232B27)
    static let verdictNoBorder = Color(light: 0x1D2A24, dark: 0xF5EFE5)
    static let verdictNoFg = Color(light: 0x1D2A24, dark: 0xF5EFE5)

    static let statusStaleBg = Color(light: 0xFCF0D2, dark: 0x3A2F14)
    static let statusStaleFg = Color(light: 0x9A6510, dark: 0xF2C870)
    static let statusDangerBg = Color(light: 0xFBE5DF, dark: 0x3D211B)
    static let statusDangerFg = Color(light: 0xB0402B, dark: 0xF2A08F)
    static let statusInfoBg = Color(light: 0xE3EEF7, dark: 0x1B2B39)
    static let statusInfoFg = Color(light: 0x2D628F, dark: 0x9CC4E6)
    static let statusOkBg = Color(light: 0xEBF5EE, dark: 0x1C3327)
    static let statusOkFg = Color(light: 0x1A5C3B, dark: 0xAEDABE)

    /// Warm card shadow: rgba(45,35,20,.06) and .05.
    static let shadow = Color(red: 45 / 255, green: 35 / 255, blue: 20 / 255)
    /// Sheet scrim: ink at 35%.
    static let scrim = Color(hex: 0x1D2A24).opacity(0.35)
}
