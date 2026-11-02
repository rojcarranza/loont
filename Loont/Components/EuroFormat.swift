// Number formats from the design system README: "€ 4.10" (symbol, no-break
// space, two decimals), "1.9 km", "16 of 18 items", "2 ×".
import Foundation

enum EuroFormat {
    /// "€ 4.10". The space is a no-break space so the amount never wraps.
    static func string(cents: Int) -> String {
        let sign = cents < 0 ? "-" : ""
        let abs = Swift.abs(cents)
        return "\(sign)€\u{00A0}\(abs / 100).\(String(format: "%02d", abs % 100))"
    }

    /// "€ 3" when whole, else "€ 3.50"; for thresholds in running text.
    static func short(cents: Int) -> String {
        cents % 100 == 0 ? "€\u{00A0}\(cents / 100)" : string(cents: cents)
    }

    /// "1.9 km", one decimal; under 100 m shows "0.1 km".
    static func kilometres(meters: Int) -> String {
        let km = max(0.1, Double(meters) / 1000)
        return String(format: "%.1f km", km)
    }

    /// "2 ×" for pieces, "1.5 kg" for weight.
    static func quantity(milli: Int, unit: String) -> String {
        let whole = milli / 1000
        let rest = milli % 1000
        let number: String
        if rest == 0 {
            number = "\(whole)"
        } else {
            var decimals = String(format: "%03d", rest)
            while decimals.hasSuffix("0") { decimals.removeLast() }
            number = "\(whole).\(decimals)"
        }
        return "\(number)\u{00A0}\(unit)"
    }

    /// "06:10" in the user's local time.
    static func clock(_ date: Date) -> String {
        let f = DateFormatter()
        f.locale = Locale(identifier: "en_GB")
        f.dateFormat = "HH:mm"
        return f.string(from: date)
    }

    /// "today", "yesterday", or "Tue 28 Oct".
    static func day(_ date: Date, now: Date = .now, calendar: Calendar = .current) -> String {
        if calendar.isDate(date, inSameDayAs: now) { return String(localized: "today", comment: "price age day") }
        if let yesterday = calendar.date(byAdding: .day, value: -1, to: now), calendar.isDate(date, inSameDayAs: yesterday) {
            return String(localized: "yesterday", comment: "price age day")
        }
        let f = DateFormatter()
        f.locale = Locale(identifier: "en_GB")
        f.dateFormat = "EEE d MMM"
        return f.string(from: date)
    }

    /// "3 days ago", "yesterday", "today".
    static func age(_ date: Date, now: Date = .now, calendar: Calendar = .current) -> String {
        let days = calendar.dateComponents([.day], from: calendar.startOfDay(for: date), to: calendar.startOfDay(for: now)).day ?? 0
        switch days {
        case ..<1: return String(localized: "today", comment: "price age day")
        case 1: return String(localized: "yesterday", comment: "price age day")
        default: return String(localized: "\(days) days ago", comment: "price age")
        }
    }
}
