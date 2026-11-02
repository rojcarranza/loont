// Form controls: quantity stepper, search field, segmented control, notice,
// wordmark (components/forms, components/feedback, components/core).
import SwiftUI

/// Quantity with big − and + targets (components/forms/QuantityStepper).
/// The minus becomes a bin at the minimum when the minimum is zero.
struct QuantityStepper: View {
    @Binding var valueMilli: Int
    var unit: String = "×"
    var prefix: String? = nil
    var minMilli = 0
    var maxMilli = 99_000
    var stepMilli = 1000
    var onRemove: (() -> Void)? = nil
    /// Replaces the quantity text, e.g. euros for the threshold.
    var format: ((Int) -> String)? = nil
    var accessibilityIdentifier: String? = nil

    var body: some View {
        HStack(spacing: 4) {
            stepButton(systemName: minMilli == 0 && valueMilli - stepMilli <= minMilli ? "trash" : "minus", label: "Less", disabled: valueMilli <= minMilli) {
                let next = max(minMilli, valueMilli - stepMilli)
                if next == 0, let onRemove { onRemove() } else { valueMilli = next }
            }
            Text(format?(valueMilli) ?? ((prefix.map { "\($0) " } ?? "") + EuroFormat.quantity(milli: valueMilli, unit: unit)))
                .font(.system(size: 18, weight: .bold))
                .monospacedDigit()
                .foregroundStyle(LoontColor.textStrong)
                .lineLimit(1)
                .fixedSize()
                .frame(minWidth: 56)
                .accessibilityIdentifier(accessibilityIdentifier.map { "\($0)-value" } ?? "stepper-value")
            stepButton(systemName: "plus", label: "More", disabled: valueMilli >= maxMilli) {
                valueMilli = min(maxMilli, valueMilli + stepMilli)
            }
        }
        .padding(4)
        .background(LoontColor.surfaceSunken, in: Capsule())
    }

    private func stepButton(systemName: String, label: LocalizedStringKey, disabled: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: systemName)
                .font(.system(size: 17, weight: .bold))
                .foregroundStyle(LoontColor.textStrong)
                .frame(width: 40, height: 40)
                .background(LoontColor.surfaceCard, in: Circle())
                .loontCardShadow()
        }
        .buttonStyle(.plain)
        .disabled(disabled)
        .opacity(disabled ? 0.35 : 1)
        .accessibilityLabel(Text(label))
        .accessibilityIdentifier(accessibilityIdentifier.map { "\($0)-\(systemName)" } ?? "stepper-\(systemName)")
    }
}

/// Product search box (components/forms/SearchField).
struct SearchField: View {
    @Binding var text: String
    var placeholder: LocalizedStringKey = "Search a product, e.g. semi-skimmed milk"
    var isFocused: FocusState<Bool>.Binding

    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(LoontColor.textMuted)
            TextField(placeholder, text: $text)
                .loontText(.body)
                .foregroundStyle(LoontColor.textStrong)
                .focused(isFocused)
                .autocorrectionDisabled()
                .textInputAutocapitalization(.never)
                .submitLabel(.search)
                .accessibilityIdentifier("product-search")
            if !text.isEmpty {
                Button {
                    text = ""
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .font(.system(size: 18))
                        .foregroundStyle(LoontColor.textFaint)
                        .frame(width: 44, height: 44)
                }
                .buttonStyle(.plain)
                .accessibilityLabel(Text("Clear search"))
            }
        }
        .padding(.leading, 16)
        .padding(.trailing, 8)
        .frame(minHeight: 52)
        .background(LoontColor.surfaceSunken, in: RoundedRectangle(cornerRadius: LoontRadius.md, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: LoontRadius.md, style: .continuous).strokeBorder(LoontColor.borderHairline, lineWidth: 1.5))
    }
}

/// Segmented control for two or three views (components/forms/Segmented).
struct SegmentedControl<Value: Hashable>: View {
    var options: [(Value, LocalizedStringKey)]
    @Binding var selection: Value

    var body: some View {
        HStack(spacing: 2) {
            ForEach(options, id: \.0) { value, label in
                let on = value == selection
                Button {
                    withAnimation(LoontMotion.standard) { selection = value }
                } label: {
                    Text(label)
                        .font(.system(size: 15, weight: on ? .bold : .semibold))
                        .foregroundStyle(on ? LoontColor.textStrong : LoontColor.textMuted)
                        .frame(maxWidth: .infinity)
                        .frame(minHeight: 40)
                        .background(on ? LoontColor.surfaceCard : .clear, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
                        .shadow(color: on ? LoontColor.shadow.opacity(0.08) : .clear, radius: 3, y: 1)
                }
                .buttonStyle(.plain)
                .accessibilityAddTraits(on ? .isSelected : [])
            }
        }
        .padding(3)
        .background(LoontColor.surfacePressed, in: RoundedRectangle(cornerRadius: LoontRadius.sm, style: .continuous))
    }
}

/// Edge-state card inside a screen (components/feedback/Notice): no prices yet,
/// prices out of date, too few to compare, offline. Say what happened and what to do.
enum NoticeTone { case info, stale, offline, danger }

struct NoticeCard: View {
    var tone: NoticeTone = .info
    var title: LocalizedStringKey? = nil
    var message: Text
    var actionLabel: LocalizedStringKey? = nil
    var action: (() -> Void)? = nil

    var body: some View {
        HStack(alignment: .top, spacing: 14) {
            Image(systemName: icon)
                .font(.system(size: 21, weight: .semibold))
                .foregroundStyle(foreground)
                .padding(.top, 1)
            VStack(alignment: .leading, spacing: 6) {
                if let title {
                    Text(title).loontText(.headline).fontWeight(.bold).foregroundStyle(LoontColor.textStrong)
                }
                message.loontText(.callout).foregroundStyle(LoontColor.textBody)
                if let actionLabel, let action {
                    LoontButton(title: actionLabel, variant: .secondary, size: .sm, action: action)
                        .padding(.top, 6)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(18)
        .background(background, in: RoundedRectangle(cornerRadius: LoontRadius.lg, style: .continuous))
        .accessibilityElement(children: .combine)
    }

    private var icon: String {
        switch tone {
        case .info: "info.circle"
        case .stale: "exclamationmark.triangle"
        case .offline: "wifi.slash"
        case .danger: "circle.slash"
        }
    }
    private var background: Color {
        switch tone {
        case .info: LoontColor.statusInfoBg
        case .stale: LoontColor.statusStaleBg
        case .offline: LoontColor.surfaceSunken
        case .danger: LoontColor.statusDangerBg
        }
    }
    private var foreground: Color {
        switch tone {
        case .info: LoontColor.statusInfoFg
        case .stale: LoontColor.statusStaleFg
        case .offline: LoontColor.textBody
        case .danger: LoontColor.statusDangerFg
        }
    }
}

/// The Loont wordmark (components/core/Wordmark): lowercase "loont" in
/// Bricolage Grotesque 800 closed with an apricot full stop. Never recolour the dot.
struct Wordmark: View {
    var size: CGFloat = 32
    var inverse = false

    var body: some View {
        HStack(alignment: .lastTextBaseline, spacing: size * 0.05) {
            Text(verbatim: "loont")
                .font(LoontFont.display(size, relativeTo: .largeTitle))
                .tracking(-0.035 * size)
                .foregroundStyle(inverse ? .white : LoontColor.textStrong)
            Circle()
                .fill(LoontColor.apricot500)
                .frame(width: size * 0.2, height: size * 0.2)
                .alignmentGuide(.lastTextBaseline) { d in d[.bottom] }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(Text(verbatim: "Loont"))
    }
}

/// Muted paragraph helper used between sections.
struct MutedText: View {
    var text: Text
    var style: LoontTextStyle = .callout

    var body: some View {
        text.loontText(style).foregroundStyle(LoontColor.textMuted).frame(maxWidth: .infinity, alignment: .leading)
    }
}
