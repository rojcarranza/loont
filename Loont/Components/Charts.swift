// Flat charts (components/charts): no axes, no gridlines, every value printed
// in euros, truncated baselines stated. Verdict store = leaf, usual = ink,
// others = pale leaf; partial totals hatched; no-price stores a dashed track.
import SwiftUI

/// The saving against the user's own threshold; past the marker = worth the trip.
struct ThresholdMeter: View {
    var savingCents: Int
    var thresholdCents: Int
    var storeName: String?

    var body: some View {
        let maxValue = Double(max(savingCents, thresholdCents, 1)) * 1.5
        let pass = savingCents >= thresholdCents && savingCents > 0
        let savingShare = min(1, max(0, Double(savingCents)) / maxValue)
        let thresholdShare = Double(thresholdCents) / maxValue
        VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .firstTextBaseline) {
                Text(storeName.map { "Saving at \($0)" } ?? "Saving")
                    .loontText(.callout).foregroundStyle(LoontColor.textBody)
                Spacer()
                Text(EuroFormat.string(cents: savingCents))
                    .font(LoontFont.display(22, relativeTo: .title2))
                    .monospacedDigit()
                    .foregroundStyle(pass ? LoontColor.brandSoftText : LoontColor.textStrong)
            }
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule().fill(LoontColor.surfaceSunken)
                    Capsule()
                        .fill(pass ? LoontColor.brand : LoontColor.ink400)
                        .frame(width: max(0, geo.size.width * savingShare))
                    RoundedRectangle(cornerRadius: 2)
                        .fill(LoontColor.textStrong)
                        .frame(width: 3, height: 32)
                        .offset(x: geo.size.width * thresholdShare - 1.5)
                }
            }
            .frame(height: 20)
            GeometryReader { geo in
                Text("Your threshold \(EuroFormat.string(cents: thresholdCents))")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(LoontColor.textStrong)
                    .fixedSize()
                    .frame(width: geo.size.width, alignment: .leading)
                    .offset(x: min(max(0, geo.size.width * thresholdShare - 60), geo.size.width - 130))
            }
            .frame(height: 20)
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(Text("Saving \(EuroFormat.string(cents: savingCents)), your threshold \(EuroFormat.string(cents: thresholdCents))"))
    }
}

struct SavingsBar: Identifiable {
    var id: String { label }
    var label: String
    var cents: Int
}

/// Vertical bars of saved euros; the last bar is highlighted.
struct SavingsBars: View {
    var data: [SavingsBar]
    var height: CGFloat = 90

    var body: some View {
        let maxValue = max(1, data.map(\.cents).max() ?? 1)
        HStack(alignment: .bottom, spacing: 10) {
            ForEach(Array(data.enumerated()), id: \.element.id) { index, bar in
                let last = index == data.count - 1
                VStack(spacing: 6) {
                    Text(EuroFormat.string(cents: bar.cents))
                        .font(.system(size: 14, weight: .bold))
                        .monospacedDigit()
                        .lineLimit(1)
                        .minimumScaleFactor(0.7)
                        .foregroundStyle(last ? LoontColor.brandSoftText : LoontColor.textBody)
                    UnevenRoundedRectangle(topLeadingRadius: 10, bottomLeadingRadius: 4, bottomTrailingRadius: 4, topTrailingRadius: 10, style: .continuous)
                        .fill(last ? LoontColor.brand : LoontColor.leaf200)
                        .frame(maxWidth: 56)
                        .frame(height: max(6, CGFloat(bar.cents) / CGFloat(maxValue) * height))
                    Text(bar.label)
                        .loontText(.caption)
                        .foregroundStyle(LoontColor.textMuted)
                        .lineLimit(1)
                }
                .frame(maxWidth: .infinity)
            }
        }
        .accessibilityElement(children: .combine)
    }
}

struct WeekTile: Identifiable {
    var id: String { label }
    var label: String
    var storeName: String
    var savingCents: Int?
}

/// Which store was cheapest for a list, week by week. Green tile = another store beat the usual one.
struct WeekStrip: View {
    var weeks: [WeekTile]
    var usualName: String

    var body: some View {
        let columns = Array(repeating: GridItem(.flexible(), spacing: 8), count: weeks.count >= 4 ? 2 : max(1, weeks.count))
        LazyVGrid(columns: columns, spacing: 8) {
            ForEach(weeks) { week in
                let other = week.storeName != usualName
                VStack(alignment: .leading, spacing: 4) {
                    Text(week.label).loontText(.caption).foregroundStyle(LoontColor.textMuted)
                    Text(week.storeName)
                        .font(LoontFont.display(18, relativeTo: .headline))
                        .foregroundStyle(other ? LoontColor.brandSoftText : LoontColor.textStrong)
                        .lineLimit(2)
                        .minimumScaleFactor(0.8)
                    Text(other && week.savingCents != nil ? "\(EuroFormat.string(cents: week.savingCents ?? 0)) less" : "cheapest")
                        .font(.system(size: 13, weight: .semibold))
                        .monospacedDigit()
                        .foregroundStyle(other ? LoontColor.brandSoftText : LoontColor.textMuted)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.top, 10).padding(.horizontal, 10).padding(.bottom, 12)
                .background(other ? LoontColor.leaf50 : LoontColor.surfaceSunken, in: RoundedRectangle(cornerRadius: LoontRadius.md, style: .continuous))
                .overlay(RoundedRectangle(cornerRadius: LoontRadius.md, style: .continuous).strokeBorder(other ? LoontColor.leaf200 : LoontColor.borderHairline, lineWidth: 1.5))
            }
        }
    }
}

struct StoreBarEntry: Identifiable {
    var id: String { chainID }
    var chainID: String
    var name: String
    var totalCents: Int?
    var matched: String
    var note: String? = nil
    var distance: String? = nil
    var partial = false
    var isVerdict = false
    var isUsual = false
    var noPricesText: String? = nil
    /// Total here minus the usual store's total on the items both price; nil for the usual store itself.
    var differenceCents: Int? = nil
    /// How many items that difference covers, when fewer than the whole list.
    var differenceItems: Int? = nil
}

/// The list totalled at every store as horizontal bars from a stated baseline.
struct StoreBars: View {
    var stores: [StoreBarEntry]
    var usualName: String

    var body: some View {
        let priced = stores.compactMap(\.totalCents)
        let maxValue = priced.max() ?? 0
        let minValue = priced.min() ?? 0
        let base = max(0, Int((Double(minValue - (maxValue - minValue)) / 1000).rounded(.down)) * 1000)
        VStack(alignment: .leading, spacing: 16) {
            ForEach(stores) { store in
                StoreBarRow(store: store, base: base, maxValue: maxValue)
            }
            Text("Bars start at \(EuroFormat.string(cents: base)). Differences compared with \(usualName), your usual store.")
                .loontText(.caption)
                .foregroundStyle(LoontColor.textFaint)
        }
    }
}

private struct StoreBarRow: View {
    var store: StoreBarEntry
    var base: Int
    var maxValue: Int

    var body: some View {
        let share: Double = {
            guard let total = store.totalCents, maxValue > base else { return 0 }
            return max(0.04, Double(total - base) / Double(maxValue - base))
        }()
        let diff = store.isUsual ? nil : store.differenceCents
        let fill: Color = store.isVerdict ? LoontColor.brand : store.isUsual ? LoontColor.ink700 : LoontColor.leaf200
        VStack(alignment: .leading, spacing: 6) {
            HStack(alignment: .firstTextBaseline, spacing: 8) {
                Text(store.name)
                    .font(.system(size: 17, weight: .bold))
                    .foregroundStyle(store.totalCents == nil ? LoontColor.textMuted : LoontColor.textStrong)
                if store.isVerdict { Pill("verdict", tone: .yes, small: true) }
                if store.isUsual { Pill("usual", tone: .outline, small: true) }
                Spacer(minLength: 8)
                Text(store.totalCents.map { EuroFormat.string(cents: $0) + (store.partial ? "*" : "") } ?? "—")
                    .font(.system(size: 17, weight: store.isVerdict ? .heavy : .semibold))
                    .monospacedDigit()
                    .foregroundStyle(store.totalCents == nil ? LoontColor.textFaint : LoontColor.textStrong)
            }
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule().fill(LoontColor.surfaceSunken)
                    if store.totalCents == nil {
                        Capsule().strokeBorder(style: StrokeStyle(lineWidth: 1.5, dash: [5, 4])).foregroundStyle(LoontColor.borderDefault)
                    } else if store.partial {
                        Capsule().fill(fill).frame(width: geo.size.width * share)
                            .overlay(alignment: .leading) {
                                HatchPattern(color: LoontColor.leaf100).frame(width: geo.size.width * share).clipShape(Capsule())
                            }
                    } else {
                        Capsule().fill(fill).frame(width: geo.size.width * share)
                    }
                }
            }
            .frame(height: 14)
            HStack {
                Text(store.totalCents == nil ? (store.noPricesText ?? String(localized: "No prices available")) : [store.matched, store.note, store.distance].compactMap { $0 }.joined(separator: " · "))
                    .loontText(.footnote).foregroundStyle(LoontColor.textMuted)
                Spacer()
                if let diff {
                    let amount = diff < 0 ? String(localized: "\(EuroFormat.string(cents: -diff)) less") : String(localized: "\(EuroFormat.string(cents: diff)) more")
                    Text(store.differenceItems.map { String(localized: "\(amount) on \($0) items") } ?? amount)
                        .font(.system(size: 14, weight: .bold))
                        .monospacedDigit()
                        .foregroundStyle(diff < 0 ? LoontColor.brandSoftText : LoontColor.textMuted)
                }
            }
        }
        .accessibilityElement(children: .combine)
        .accessibilityIdentifier("store-bar-\(store.chainID)")
    }
}

/// Diagonal hatching for partial totals.
private struct HatchPattern: View {
    var color: Color
    var body: some View {
        Canvas { context, size in
            var x: CGFloat = -size.height
            while x < size.width + size.height {
                var path = Path()
                path.move(to: CGPoint(x: x, y: size.height))
                path.addLine(to: CGPoint(x: x + size.height, y: 0))
                context.stroke(path, with: .color(color), lineWidth: 3)
                x += 9
            }
        }
    }
}
