// Verdict components (components/verdict): VerdictCard, StrategyRow,
// SavingsHero, InsightRow. "Worth it." and "Not worth it." carry the same
// size, weight and border; red is never used for the no.
import SwiftUI

struct VerdictCard: View {
    var worthIt: Bool
    var instruction: Text?
    var detail: Text?

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Image(systemName: worthIt ? "checkmark" : "house.fill")
                .font(.system(size: 20, weight: .heavy))
                .foregroundStyle(worthIt ? LoontColor.textOnBrand : LoontColor.textOnInverse)
                .frame(width: 44, height: 44)
                .background(worthIt ? LoontColor.brand : LoontColor.surfaceInverse, in: Circle())
            Text(worthIt ? "Worth it." : "Not worth it.")
                .loontText(.verdict)
                .foregroundStyle(worthIt ? LoontColor.verdictYesFg : LoontColor.verdictNoFg)
                .fixedSize(horizontal: false, vertical: true)
                .accessibilityIdentifier("verdict-headline")
            if let instruction {
                instruction
                    .font(.system(size: 22, weight: .semibold))
                    .foregroundStyle(LoontColor.textStrong)
                    .fixedSize(horizontal: false, vertical: true)
            }
            if let detail {
                detail
                    .loontText(.callout)
                    .foregroundStyle(LoontColor.textBody)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(.top, 22).padding(.horizontal, 22).padding(.bottom, 24)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(worthIt ? LoontColor.verdictYesBg : LoontColor.verdictNoBg, in: RoundedRectangle(cornerRadius: LoontRadius.xl, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: LoontRadius.xl, style: .continuous).strokeBorder(worthIt ? LoontColor.verdictYesBorder : LoontColor.verdictNoBorder, lineWidth: 2.5))
        .accessibilityElement(children: .combine)
    }
}

/// One of the three strategies under a verdict: single store, usual store, best split.
struct StrategyRowView: View {
    var label: Text
    var tag: LocalizedStringKey? = nil
    var totalCents: Int
    var partial = false
    var extra: String? = nil
    var recommended = false

    var body: some View {
        HStack(spacing: 12) {
            Group {
                if recommended {
                    Image(systemName: "checkmark.circle").font(.system(size: 22, weight: .semibold)).foregroundStyle(LoontColor.brand)
                } else {
                    Color.clear
                }
            }
            .frame(width: 24, height: 24)
            (label + (tag.map { Text(" (") + Text($0) + Text(")") } ?? Text("")))
                .loontText(.body)
                .fontWeight(recommended ? .bold : .medium)
                .foregroundStyle(LoontColor.textStrong)
                .frame(maxWidth: .infinity, alignment: .leading)
            VStack(alignment: .trailing, spacing: 1) {
                Text(EuroFormat.string(cents: totalCents) + (partial ? "*" : ""))
                    .font(.system(size: 18, weight: recommended ? .heavy : .semibold))
                    .monospacedDigit()
                    .foregroundStyle(LoontColor.textStrong)
                if let extra {
                    Text(extra).loontText(.footnote).foregroundStyle(LoontColor.textMuted)
                }
            }
        }
        .padding(.vertical, 10)
        .padding(.horizontal, LoontSpace.rowPaddingX)
        .frame(minHeight: LoontSpace.rowMinHeight)
        .accessibilityElement(children: .combine)
    }
}

/// Insights hero: "Saved this month" and the big euro figure on leaf green,
/// with the apricot disc bleeding off the corner.
struct SavingsHero: View {
    var label: LocalizedStringKey = "Saved this month"
    var cents: Int
    var caption: Text?

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label)
                .font(.system(size: 15, weight: .bold))
                .textCase(.uppercase)
                .tracking(0.9)
                .foregroundStyle(LoontColor.leaf100)
            Text(EuroFormat.string(cents: cents))
                .font(LoontFont.display(56, relativeTo: .largeTitle))
                .tracking(-1.7)
                .monospacedDigit()
                .foregroundStyle(.white)
                .accessibilityIdentifier("saved-this-month")
            if let caption {
                caption.loontText(.callout).foregroundStyle(LoontColor.leaf50)
            }
        }
        .padding(.top, 22).padding(.horizontal, 22).padding(.bottom, 24)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background {
            ZStack(alignment: .bottomTrailing) {
                LoontColor.leaf700
                Circle().fill(LoontColor.apricot500).frame(width: 120, height: 120).offset(x: 34, y: 64)
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: LoontRadius.xl, style: .continuous))
        .accessibilityElement(children: .combine)
    }
}

/// One plain-sentence finding from the user's own lists, with an apricot icon dot.
struct InsightRow: View {
    var icon: String = "sparkles"
    var text: Text

    var body: some View {
        HStack(alignment: .top, spacing: 14) {
            Image(systemName: icon)
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(LoontColor.saving)
                .frame(width: 36, height: 36)
                .background(LoontColor.savingSoft, in: Circle())
            text
                .loontText(.body)
                .foregroundStyle(LoontColor.textStrong)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.top, 5)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(.vertical, 14)
        .padding(.horizontal, LoontSpace.rowPaddingX)
    }
}
