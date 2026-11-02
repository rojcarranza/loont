// iOS inset-grouped container (components/lists/GroupedSection): header,
// white rounded card with hairline dividers between rows, footer.
import SwiftUI

struct GroupedSection<Content: View>: View {
    var header: LocalizedStringKey? = nil
    var footer: Text? = nil
    @ViewBuilder var content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            if let header {
                Text(header)
                    .font(.system(size: 14, weight: .bold))
                    .textCase(.uppercase)
                    .tracking(0.84)
                    .foregroundStyle(LoontColor.textMuted)
                    .padding(.horizontal, LoontSpace.rowPaddingX)
            }
            _VariadicView.Tree(DividedRows()) { content }
                .clipShape(RoundedRectangle(cornerRadius: LoontRadius.lg, style: .continuous))
                .loontCard()
            if let footer {
                footer
                    .loontText(.footnote)
                    .foregroundStyle(LoontColor.textMuted)
                    .padding(.horizontal, LoontSpace.rowPaddingX)
            }
        }
    }
}

private struct DividedRows: _VariadicView_UnaryViewRoot {
    @ViewBuilder
    func body(children: _VariadicView.Children) -> some View {
        VStack(spacing: 0) {
            ForEach(children) { child in
                if child.id != children.first?.id {
                    Rectangle().fill(LoontColor.borderHairline).frame(height: 1)
                }
                child
            }
        }
    }
}

/// A white chart card with an optional uppercase title and a footnote caption.
struct ChartCard<Content: View>: View {
    var title: LocalizedStringKey? = nil
    var caption: Text? = nil
    @ViewBuilder var content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            if let title {
                Text(title)
                    .font(.system(size: 14, weight: .bold))
                    .textCase(.uppercase)
                    .tracking(0.84)
                    .foregroundStyle(LoontColor.textMuted)
                    .padding(.horizontal, LoontSpace.rowPaddingX)
            }
            content
                .padding(.vertical, 18)
                .padding(.horizontal, LoontSpace.rowPaddingX)
                .frame(maxWidth: .infinity, alignment: .leading)
                .loontCard()
            if let caption {
                caption
                    .loontText(.footnote)
                    .foregroundStyle(LoontColor.textMuted)
                    .padding(.horizontal, LoontSpace.rowPaddingX)
            }
        }
    }
}
