// Type from docs/ux/design-system/tokens/typography.css.
// Bricolage Grotesque 800 (optical size 96) for verdicts, money and large
// titles; SF Pro Text stands in for Figtree, as the README allows, which also
// gives every text role Dynamic Type. Sizes are points at the default size.
import CoreText
import SwiftUI
import UIKit

enum LoontFont {
    /// PostScript name of the bundled variable font's default instance: weight 800, optical size 96.
    static let displayName = "BricolageGrotesque96ptExtraBold-Regular"

    /// Registers the bundled display font. Idempotent.
    static func registerFonts() {
        guard let url = Bundle.main.url(forResource: "BricolageGrotesque", withExtension: "ttf") else { return }
        CTFontManagerRegisterFontsForURL(url as CFURL, .process, nil)
    }

    /// Whether the display font is available, for tests and a fallback check.
    static var displayFontIsAvailable: Bool {
        UIFont(name: displayName, size: 20) != nil
    }

    static func display(_ size: CGFloat, relativeTo style: Font.TextStyle = .title) -> Font {
        if displayFontIsAvailable {
            return .custom(displayName, size: size, relativeTo: style)
        }
        return .system(size: size, weight: .heavy, design: .rounded)
    }

    static func displayUIFont(_ size: CGFloat) -> UIFont {
        UIFont(name: displayName, size: size) ?? .systemFont(ofSize: size, weight: .heavy)
    }
}

/// The text roles of the design system. Each scales with Dynamic Type.
enum LoontTextStyle {
    case verdict, money, largeTitle, title1, title2, title3, headline, body, bodyStrong, callout, calloutStrong, footnote, footnoteStrong, caption, tab

    var size: CGFloat {
        switch self {
        case .verdict: 44
        case .money: 40
        case .largeTitle: 34
        case .title1: 28
        case .title2: 22
        case .title3: 20
        case .headline, .body, .bodyStrong: 18
        case .callout, .calloutStrong: 16
        case .footnote, .footnoteStrong: 14
        case .caption: 13
        case .tab: 12
        }
    }

    var isDisplay: Bool {
        switch self {
        case .verdict, .money, .largeTitle, .title1, .title2: true
        default: false
        }
    }

    var weight: Font.Weight {
        switch self {
        case .verdict, .money, .largeTitle, .title1: .heavy
        case .title2, .bodyStrong, .footnoteStrong: .bold
        case .title3, .headline, .calloutStrong: .semibold
        case .caption, .tab: .medium
        case .body, .callout, .footnote: .regular
        }
    }

    var relativeTo: Font.TextStyle {
        switch self {
        case .verdict, .money, .largeTitle: .largeTitle
        case .title1: .title
        case .title2: .title2
        case .title3: .title3
        case .headline: .headline
        case .body, .bodyStrong: .body
        case .callout, .calloutStrong: .callout
        case .footnote, .footnoteStrong: .footnote
        case .caption: .caption
        case .tab: .caption2
        }
    }

    var font: Font {
        if isDisplay {
            return LoontFont.display(size, relativeTo: relativeTo)
        }
        return .system(size: size, weight: weight)
    }
}

/// Applies a Loont text role, scaled with Dynamic Type for the SF text roles too.
private struct LoontTextModifier: ViewModifier {
    let style: LoontTextStyle
    @ScaledMetric private var scale: CGFloat

    init(style: LoontTextStyle) {
        self.style = style
        _scale = ScaledMetric(wrappedValue: 1, relativeTo: style.relativeTo)
    }

    func body(content: Content) -> some View {
        if style.isDisplay {
            content.font(style.font).tracking(-0.02 * style.size)
        } else {
            content.font(.system(size: style.size * scale, weight: style.weight))
        }
    }
}

extension View {
    func loontText(_ style: LoontTextStyle) -> some View {
        modifier(LoontTextModifier(style: style))
    }
}
