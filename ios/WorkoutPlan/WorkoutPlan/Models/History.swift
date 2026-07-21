import Foundation

/// What kind of session was completed. Drives icons and weekly stats.
enum SessionKind: String, Codable, CaseIterable {
    case walk
    case intervalWalk
    case runWalk
    case strength
    case mobility

    var displayName: String {
        switch self {
        case .walk:         return "Walk"
        case .intervalWalk: return "Interval Walk"
        case .runWalk:      return "Run-Walk"
        case .strength:     return "Strength"
        case .mobility:     return "Mobility"
        }
    }

    var symbol: String {
        switch self {
        case .walk:         return "figure.walk"
        case .intervalWalk: return "figure.walk.motion"
        case .runWalk:      return "figure.run"
        case .strength:     return "figure.strengthtraining.functional"
        case .mobility:     return "figure.cooldown"
        }
    }

    /// Whether this counts toward weekly walking minutes.
    var isWalking: Bool {
        self == .walk || self == .intervalWalk || self == .runWalk
    }
}

/// A completed session saved to history.
struct LoggedSession: Identifiable, Codable, Hashable {
    var id = UUID()
    var kind: SessionKind
    var title: String
    var date: Date
    var durationSeconds: Int
    var detail: String?
    var notes: String?

    var minutes: Int { Int((Double(durationSeconds) / 60).rounded()) }
}
