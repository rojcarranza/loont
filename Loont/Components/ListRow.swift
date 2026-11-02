// Tappable row (components/lists/ListRow): optional icon tile, title,
// subtitle, value and chevron. Min height 60. Press shows the pressed surface.
import SwiftUI

enum TileTone { case brand, neutral, saving }

struct IconTile: View {
    var systemName: String
    var tone: TileTone = .brand
    var round = false

    var body: some View {
        Image(systemName: systemName)
            .font(.system(size: 17, weight: .semibold))
            .foregroundStyle(foreground)
            .frame(width: 36, height: 36)
            .background(background, in: RoundedRectangle(cornerRadius: round ? 18 : LoontRadius.sm, style: .continuous))
    }

    private var background: Color {
        switch tone {
        case .brand: LoontColor.brandSoftStrong
        case .neutral: LoontColor.surfaceSunken
        case .saving: LoontColor.savingSoft
        }
    }
    private var foreground: Color {
        switch tone {
        case .brand: LoontColor.brandSoftText
        case .neutral: LoontColor.textBody
        case .saving: LoontColor.saving
        }
    }
}

struct RowPressStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .background(configuration.isPressed ? LoontColor.surfacePressed : .clear)
    }
}

struct ListRow<Leading: View, Trailing: View>: View {
    var title: Text
    var subtitle: Text? = nil
    var value: Text? = nil
    var chevron = true
    var destructive = false
    var disabled = false
    var action: (() -> Void)? = nil
    @ViewBuilder var leading: Leading
    @ViewBuilder var trailing: Trailing

    var body: some View {
        if let action, !disabled {
            Button(action: action) { content }
                .buttonStyle(RowPressStyle())
                .accessibilityElement(children: .combine)
        } else {
            content.opacity(disabled ? 0.45 : 1)
        }
    }

    private var content: some View {
        HStack(spacing: 14) {
            leading
            VStack(alignment: .leading, spacing: 2) {
                title
                    .loontText(.body)
                    .fontWeight(.semibold)
                    .foregroundStyle(destructive ? LoontColor.statusDangerFg : LoontColor.textStrong)
                    .multilineTextAlignment(.leading)
                if let subtitle {
                    subtitle
                        .loontText(.footnote)
                        .foregroundStyle(LoontColor.textMuted)
                        .multilineTextAlignment(.leading)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            if let value {
                value
                    .loontText(.callout)
                    .foregroundStyle(LoontColor.textMuted)
                    .multilineTextAlignment(.trailing)
            }
            trailing
            if chevron, action != nil {
                Image(systemName: "chevron.right")
                    .font(.system(size: 15, weight: .bold))
                    .foregroundStyle(LoontColor.textFaint)
            }
        }
        .padding(.vertical, 10)
        .padding(.horizontal, LoontSpace.rowPaddingX)
        .frame(minHeight: LoontSpace.rowMinHeight)
        .frame(maxWidth: .infinity, alignment: .leading)
        .contentShape(Rectangle())
    }
}

extension ListRow where Leading == EmptyView, Trailing == EmptyView {
    init(title: Text, subtitle: Text? = nil, value: Text? = nil, chevron: Bool = true, destructive: Bool = false, disabled: Bool = false, action: (() -> Void)? = nil) {
        self.init(title: title, subtitle: subtitle, value: value, chevron: chevron, destructive: destructive, disabled: disabled, action: action, leading: { EmptyView() }, trailing: { EmptyView() })
    }
}

extension ListRow where Leading == IconTile, Trailing == EmptyView {
    init(icon: String, tone: TileTone = .brand, title: Text, subtitle: Text? = nil, value: Text? = nil, chevron: Bool = true, destructive: Bool = false, disabled: Bool = false, action: (() -> Void)? = nil) {
        self.init(title: title, subtitle: subtitle, value: value, chevron: chevron, destructive: destructive, disabled: disabled, action: action, leading: { IconTile(systemName: icon, tone: tone) }, trailing: { EmptyView() })
    }
}

extension ListRow where Leading == EmptyView {
    init(title: Text, subtitle: Text? = nil, value: Text? = nil, chevron: Bool = true, destructive: Bool = false, disabled: Bool = false, action: (() -> Void)? = nil, @ViewBuilder trailing: () -> Trailing) {
        self.init(title: title, subtitle: subtitle, value: value, chevron: chevron, destructive: destructive, disabled: disabled, action: action, leading: { EmptyView() }, trailing: trailing)
    }
}

extension ListRow where Leading == IconTile {
    init(icon: String, tone: TileTone = .brand, title: Text, subtitle: Text? = nil, value: Text? = nil, chevron: Bool = true, destructive: Bool = false, disabled: Bool = false, action: (() -> Void)? = nil, @ViewBuilder trailing: () -> Trailing) {
        self.init(title: title, subtitle: subtitle, value: value, chevron: chevron, destructive: destructive, disabled: disabled, action: action, leading: { IconTile(systemName: icon, tone: tone) }, trailing: trailing)
    }
}

/// Single-choice row with a check circle (components/forms/ChoiceRow).
struct ChoiceRow: View {
    var label: Text
    var detail: Text? = nil
    var icon: String? = nil
    var selected: Bool
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 14) {
                if let icon {
                    Image(systemName: icon)
                        .font(.system(size: 20, weight: .medium))
                        .foregroundStyle(selected ? LoontColor.brandSoftText : LoontColor.textMuted)
                        .frame(width: 28)
                }
                VStack(alignment: .leading, spacing: 2) {
                    label.loontText(.body).fontWeight(selected ? .bold : .medium).foregroundStyle(LoontColor.textStrong)
                    if let detail { detail.loontText(.footnote).foregroundStyle(LoontColor.textMuted) }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                ZStack {
                    Circle().strokeBorder(selected ? .clear : LoontColor.borderDefault, lineWidth: 2)
                    if selected {
                        Circle().fill(LoontColor.brand)
                        Image(systemName: "checkmark").font(.system(size: 13, weight: .heavy)).foregroundStyle(LoontColor.textOnBrand)
                    }
                }
                .frame(width: 28, height: 28)
            }
            .padding(.vertical, 10)
            .padding(.horizontal, LoontSpace.rowPaddingX)
            .frame(minHeight: LoontSpace.rowMinHeight)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(selected ? LoontColor.brandSoft : .clear)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(selected ? .isSelected : [])
    }
}

/// In-store checklist item with a big round tick (components/forms/CheckRow).
struct CheckRow: View {
    var label: Text
    var detail: Text? = nil
    @Binding var checked: Bool

    var body: some View {
        Button {
            withAnimation(LoontMotion.quick) { checked.toggle() }
        } label: {
            HStack(spacing: 14) {
                ZStack {
                    Circle().strokeBorder(checked ? .clear : LoontColor.borderDefault, lineWidth: 2)
                    if checked {
                        Circle().fill(LoontColor.brand)
                        Image(systemName: "checkmark").font(.system(size: 14, weight: .heavy)).foregroundStyle(LoontColor.textOnBrand)
                    }
                }
                .frame(width: 30, height: 30)
                VStack(alignment: .leading, spacing: 2) {
                    label
                        .loontText(.body).fontWeight(.semibold)
                        .foregroundStyle(checked ? LoontColor.textFaint : LoontColor.textStrong)
                        .strikethrough(checked)
                    if let detail { detail.loontText(.footnote).foregroundStyle(LoontColor.textMuted) }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            .padding(.vertical, 10)
            .padding(.horizontal, LoontSpace.rowPaddingX)
            .frame(minHeight: LoontSpace.rowMinHeight)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(checked ? .isSelected : [])
    }
}
