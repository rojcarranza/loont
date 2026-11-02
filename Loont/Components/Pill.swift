// Small rounded label (components/display/Pill): verdict pills on list rows,
// status tags, saving chips. Pills never carry chain colours or logos.
import SwiftUI

enum PillTone { case yes, no, neutral, outline, saving, stale, danger, info, brand }

struct Pill: View {
    var text: LocalizedStringKey
    var tone: PillTone = .neutral
    var small = false
    var icon: String? = nil

    init(_ text: LocalizedStringKey, tone: PillTone = .neutral, small: Bool = false, icon: String? = nil) {
        self.text = text
        self.tone = tone
        self.small = small
        self.icon = icon
    }

    var body: some View {
        HStack(spacing: 5) {
            if let icon { Image(systemName: icon).font(.system(size: small ? 11 : 13, weight: .bold)) }
            Text(text)
        }
        .font(.system(size: small ? 13 : 14, weight: small ? .semibold : .bold))
        .lineLimit(1)
        .padding(.vertical, small ? 2 : 5)
        .padding(.horizontal, small ? 9 : 12)
        .foregroundStyle(foreground)
        .background(background, in: Capsule())
        .overlay(Capsule().strokeBorder(border, lineWidth: 1.5))
    }

    private var background: Color {
        switch tone {
        case .yes: LoontColor.brand
        case .no, .outline: tone == .no ? LoontColor.surfaceCard : .clear
        case .neutral: LoontColor.surfaceSunken
        case .saving: LoontColor.savingSoft
        case .stale: LoontColor.statusStaleBg
        case .danger: LoontColor.statusDangerBg
        case .info: LoontColor.statusInfoBg
        case .brand: LoontColor.brandSoftStrong
        }
    }
    private var foreground: Color {
        switch tone {
        case .yes: LoontColor.textOnBrand
        case .no: LoontColor.textStrong
        case .neutral, .outline: LoontColor.textBody
        case .saving: LoontColor.saving
        case .stale: LoontColor.statusStaleFg
        case .danger: LoontColor.statusDangerFg
        case .info: LoontColor.statusInfoFg
        case .brand: LoontColor.brandSoftText
        }
    }
    private var border: Color {
        switch tone {
        case .yes: LoontColor.brand
        case .no: LoontColor.borderStrong
        case .outline: LoontColor.borderDefault
        default: .clear
        }
    }
}

/// Match-confidence dot (components/display/MatchDot): full = exact everywhere,
/// half = substitute somewhere, empty = not comparable.
enum MatchDotState { case exact, substitute, none }

struct MatchDot: View {
    var state: MatchDotState
    var size: CGFloat = 14

    var body: some View {
        ZStack {
            Circle().strokeBorder(LoontColor.textStrong, lineWidth: 2)
            switch state {
            case .exact:
                Circle().fill(LoontColor.textStrong)
            case .substitute:
                Circle().fill(LoontColor.textStrong)
                    .mask(alignment: .leading) { Rectangle().frame(width: size / 2) }
            case .none:
                EmptyView()
            }
        }
        .frame(width: size, height: size)
        .accessibilityLabel(label)
    }

    private var label: Text {
        switch state {
        case .exact: Text("Exact match at every store")
        case .substitute: Text("Substitute at one or more stores")
        case .none: Text("Not comparable")
        }
    }
}

/// Every price shows its age (components/display/PriceAge): quiet grey when
/// fresh, amber when stale.
struct PriceAgeView: View {
    var label: LocalizedStringKey = "Prices from"
    var date: Date
    var stale = false
    var staleText: String? = nil
    /// "prices 06:10" in a nav bar: the day is left out when it is today.
    var compact = false

    var body: some View {
        if stale {
            HStack(spacing: 6) {
                Image(systemName: "exclamationmark.triangle").font(.system(size: 12, weight: .bold))
                Text(staleText ?? String(localized: "Stale"))
            }
            .font(.system(size: 13, weight: .bold))
            .foregroundStyle(LoontColor.statusStaleFg)
            .padding(.vertical, 3).padding(.horizontal, 10)
            .background(LoontColor.statusStaleBg, in: Capsule())
        } else {
            HStack(spacing: 5) {
                Image(systemName: "clock").font(.system(size: 12, weight: .semibold))
                if compact, Calendar.current.isDateInToday(date) {
                    Text(label) + Text(" \(EuroFormat.clock(date))")
                } else {
                    Text(label) + Text(" \(EuroFormat.day(date)) \(EuroFormat.clock(date))")
                }
            }
            .font(.system(size: 14, weight: .medium))
            .monospacedDigit()
            .foregroundStyle(LoontColor.textMuted)
        }
    }
}
