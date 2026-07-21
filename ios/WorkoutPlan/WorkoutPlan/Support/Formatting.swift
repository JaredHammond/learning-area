import Foundation

enum Format {

    /// Seconds → "m:ss" (e.g. 90 → "1:30").
    static func clock(_ seconds: Int) -> String {
        let s = max(0, seconds)
        return String(format: "%d:%02d", s / 60, s % 60)
    }

    /// Seconds → rounded "42 min" (nil if zero).
    static func minutes(_ seconds: Int) -> String {
        let m = Int((Double(max(0, seconds)) / 60).rounded())
        return "\(m) min"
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

    static let weekdayFormatter: DateFormatter = {
        let f = DateFormatter()
        f.dateFormat = "EEE"
        return f
    }()
}
