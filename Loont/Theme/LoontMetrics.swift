// Spacing, radii, sizes, elevation and motion from tokens/spacing.css.
import SwiftUI
import UIKit

enum LoontSpace {
    static let s1: CGFloat = 4
    static let s2: CGFloat = 8
    static let s3: CGFloat = 12
    static let s4: CGFloat = 16
    static let s5: CGFloat = 20
    static let s6: CGFloat = 24
    static let s7: CGFloat = 32
    static let s8: CGFloat = 40
    static let s9: CGFloat = 56
    /// 20 pt on iPhone, 32 pt on iPad (regular width).
    static func screenMargin(_ sizeClass: UserInterfaceSizeClass?) -> CGFloat {
        sizeClass == .regular ? 32 : 20
    }
    static let rowPaddingY: CGFloat = 14
    static let rowPaddingX: CGFloat = 16
    static let tapMin: CGFloat = 48
    static let controlLg: CGFloat = 56
    static let controlMd: CGFloat = 48
    static let controlSm: CGFloat = 36
    static let rowMinHeight: CGFloat = 60
    /// Content on iPad is capped so a verdict never stretches across a 13-inch screen.
    static let readableWidth: CGFloat = 680
}

enum LoontRadius {
    static let xs: CGFloat = 6
    static let sm: CGFloat = 10
    static let md: CGFloat = 14
    static let lg: CGFloat = 20
    static let xl: CGFloat = 28
    static let pill: CGFloat = 999
}

enum LoontMotion {
    static let fast: Double = 0.12
    static let base: Double = 0.22
    static let slow: Double = 0.36
    static let pressScale: CGFloat = 0.97
    static var standard: Animation { .timingCurve(0.2, 0.8, 0.2, 1, duration: base) }
    static var quick: Animation { .timingCurve(0.2, 0.8, 0.2, 1, duration: fast) }
}

extension View {
    /// The card shadow: two warm, very low layers.
    func loontCardShadow() -> some View {
        self
            .shadow(color: LoontColor.shadow.opacity(0.06), radius: 1, y: 1)
            .shadow(color: LoontColor.shadow.opacity(0.05), radius: 4, y: 2)
    }

    /// A white card with the large radius and the card shadow.
    func loontCard(radius: CGFloat = LoontRadius.lg) -> some View {
        self
            .background(LoontColor.surfaceCard, in: RoundedRectangle(cornerRadius: radius, style: .continuous))
            .loontCardShadow()
    }

    /// Caps content width on wide screens and centres it.
    func loontReadableWidth() -> some View {
        frame(maxWidth: LoontSpace.readableWidth)
            .frame(maxWidth: .infinity)
    }
}

/// "iPhone" or "iPad", for copy that names the device the person holds.
enum Device {
    static var word: String {
        UIDevice.current.userInterfaceIdiom == .pad ? "iPad" : "iPhone"
    }
}
