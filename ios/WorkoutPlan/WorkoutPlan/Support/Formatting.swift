import Foundation

enum Format {

    /// Seconds → "m:ss" (e.g. 90 → "1:30").
    static func clock(_ seconds: Int) -> String {
        let s = max(0, seconds)
        return String(format: "%d:%02d", s / 60, s % 60)
    }

    /// Weight without trailing ".0" (e.g. 60.0 → "60", 62.5 → "62.5").
    static func weight(_ value: Double) -> String {
        if value == value.rounded() {
            return String(Int(value))
        }
        return String(format: "%.1f", value)
    }

    static let dayFormatter: DateFormatter = {
        let f = DateFormatter()
        f.dateStyle = .medium
        f.timeStyle = .none
        return f
    }()

    static let dayTimeFormatter: DateFormatter = {
        let f = DateFormatter()
        f.dateStyle = .medium
        f.timeStyle = .short
        return f
    }()

    /// Seconds → "42 min" style duration.
    static func duration(_ seconds: Int?) -> String? {
        guard let seconds, seconds > 0 else { return nil }
        let minutes = Int((Double(seconds) / 60).rounded())
        return "\(max(1, minutes)) min"
    }
}
