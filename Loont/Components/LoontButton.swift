// Big, thumb-friendly action button (components/core/Button): one primary per
// screen, full width at the bottom with a footnote under it. Press: scale .97
// and a darker fill. Secondary carries the "Not worth it" path so the no is as
// plain as the yes.
import SwiftUI

enum LoontButtonVariant { case primary, secondary, tonal, plain, danger }
enum LoontButtonSize { case lg, md, sm }

struct LoontButtonStyle: ButtonStyle {
    var variant: LoontButtonVariant = .primary
    var size: LoontButtonSize = .lg
    var block = false
    @Environment(\.isEnabled) private var isEnabled

    func makeBody(configuration: Configuration) -> some View {
        let pressed = configuration.isPressed
        configuration.label
            .font(font)
            .foregroundStyle(foreground)
            .padding(.horizontal, horizontalPadding)
            .frame(maxWidth: block ? .infinity : nil)
            .frame(minHeight: height)
            .background(pressed ? pressedFill : fill, in: shape)
            .overlay(shape.strokeBorder(border, lineWidth: 2))
            .opacity(isEnabled ? 1 : 0.4)
            .scaleEffect(pressed ? LoontMotion.pressScale : 1)
            .animation(LoontMotion.quick, value: pressed)
            .contentShape(shape)
    }

    private var shape: RoundedRectangle {
        RoundedRectangle(cornerRadius: size == .sm ? LoontRadius.pill : LoontRadius.md, style: .continuous)
    }
    private var height: CGFloat {
        switch size {
        case .lg: LoontSpace.controlLg
        case .md: LoontSpace.controlMd
        case .sm: LoontSpace.controlSm
        }
    }
    private var horizontalPadding: CGFloat {
        switch size {
        case .lg: 24
        case .md: 20
        case .sm: 14
        }
    }
    private var font: Font {
        switch size {
        case .lg: .system(size: 18, weight: .bold)
        case .md: .system(size: 17, weight: .semibold)
        case .sm: .system(size: 15, weight: .semibold)
        }
    }
    private var fill: Color {
        switch variant {
        case .primary: LoontColor.brand
        case .secondary, .danger: LoontColor.surfaceCard
        case .tonal: LoontColor.brandSoftStrong
        case .plain: .clear
        }
    }
    private var pressedFill: Color {
        switch variant {
        case .primary: LoontColor.brandPressed
        case .secondary, .plain: LoontColor.surfacePressed
        case .tonal: LoontColor.leaf200
        case .danger: LoontColor.statusDangerBg
        }
    }
    private var foreground: Color {
        switch variant {
        case .primary: LoontColor.textOnBrand
        case .secondary: LoontColor.textStrong
        case .tonal: LoontColor.brandSoftText
        case .plain: LoontColor.textLink
        case .danger: LoontColor.statusDangerFg
        }
    }
    private var border: Color {
        switch variant {
        case .primary: LoontColor.brand
        case .secondary: LoontColor.borderStrong
        case .danger: LoontColor.statusDangerFg
        case .tonal, .plain: .clear
        }
    }
}

/// A button with the Loont look and an optional leading or trailing SF Symbol.
struct LoontButton: View {
    var title: LocalizedStringKey
    var icon: String? = nil
    var trailingIcon: String? = nil
    var variant: LoontButtonVariant = .primary
    var size: LoontButtonSize = .lg
    var block = false
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                if let icon { Image(systemName: icon).font(.system(size: iconSize, weight: .semibold)) }
                Text(title).multilineTextAlignment(.center)
                if let trailingIcon { Image(systemName: trailingIcon).font(.system(size: iconSize, weight: .semibold)) }
            }
        }
        .buttonStyle(LoontButtonStyle(variant: variant, size: size, block: block))
    }

    private var iconSize: CGFloat {
        switch size {
        case .lg: 20
        case .md: 18
        case .sm: 16
        }
    }
}

/// The pinned footer under a screen: one primary action and a one-line footnote.
struct PrimaryFooter<Content: View>: View {
    var note: LocalizedStringKey? = nil
    @ViewBuilder var content: Content
    @Environment(\.horizontalSizeClass) private var sizeClass

    var body: some View {
        VStack(spacing: 8) {
            content
            if let note {
                Text(note)
                    .loontText(.footnote)
                    .foregroundStyle(LoontColor.textMuted)
                    .multilineTextAlignment(.center)
            }
        }
        .loontReadableWidth()
        .padding(.horizontal, LoontSpace.screenMargin(sizeClass))
        .padding(.top, 12)
        .padding(.bottom, 8)
        .frame(maxWidth: .infinity)
        .background(LoontColor.bgApp)
        .overlay(alignment: .top) { Rectangle().fill(LoontColor.borderHairline).frame(height: 1) }
    }
}
