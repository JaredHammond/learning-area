import Foundation

// MARK: - Strength

/// One strength movement. Some are rep-based ("12 reps", "15 each side"),
/// some are timed holds (planks) — `holdSeconds` drives an optional countdown.
struct StrengthExercise: Identifiable, Codable, Hashable {
    var id = UUID()
    var name: String
    var sets: Int
    /// Human-readable target, e.g. "12 reps", "15 each side", "20–40 sec".
    var detail: String
    /// If this is a timed hold, the suggested seconds for the built-in hold timer.
    var holdSeconds: Int?
    /// Whether the movement is performed per side (affects display only).
    var perSide: Bool
    var notes: String?
    /// How to make it harder once it's easy.
    var progression: String?
    var restSeconds: Int

    init(
        name: String,
        sets: Int,
        detail: String,
        holdSeconds: Int? = nil,
        perSide: Bool = false,
        notes: String? = nil,
        progression: String? = nil,
        restSeconds: Int = 45
    ) {
        self.name = name
        self.sets = sets
        self.detail = detail
        self.holdSeconds = holdSeconds
        self.perSide = perSide
        self.notes = notes
        self.progression = progression
        self.restSeconds = restSeconds
    }

    var isTimed: Bool { holdSeconds != nil }
}

/// A labelled block of strength exercises (e.g. "A. Glutes & Hips").
struct StrengthGroup: Identifiable, Codable, Hashable {
    var id = UUID()
    var title: String
    var blurb: String?
    var exercises: [StrengthExercise]
}

// MARK: - Mobility

/// A single timed mobility / stretch move done after a walk.
struct MobilityMove: Identifiable, Codable, Hashable {
    var id = UUID()
    var name: String
    /// Seconds to hold (per side if `perSide`).
    var seconds: Int
    var perSide: Bool
    var detail: String?

    init(name: String, seconds: Int, perSide: Bool = false, detail: String? = nil) {
        self.name = name
        self.seconds = seconds
        self.perSide = perSide
        self.detail = detail
    }
}

// MARK: - Walking

/// One stage of the walking progression, covering a range of program weeks.
struct WalkPhase: Identifiable, Codable, Hashable {
    var id = UUID()
    var startWeek: Int
    var endWeek: Int
    var title: String
    /// The prescription text, e.g. "25–30 min, 4–5×/week, last 5 min brisk".
    var prescription: String
    /// The primary walk-timer target for this phase, in minutes.
    var targetMinutes: Int
    var notes: String
    /// Whether this phase includes the brisk/easy interval walk.
    var hasIntervals: Bool

    var weekLabel: String {
        startWeek == endWeek ? "Week \(startWeek)" : "Weeks \(startWeek)–\(endWeek)"
    }

    func contains(week: Int) -> Bool {
        week >= startWeek && week <= endWeek
    }
}

// MARK: - Run-walk progression

/// A rung on the run-walk ladder for returning to running (week 8+).
struct RunWalkLevel: Identifiable, Hashable {
    var id: Int
    var runSeconds: Int
    var walkSeconds: Int
    var rounds: Int
    var label: String
}

// MARK: - Sample week

struct ScheduleDay: Identifiable, Codable, Hashable {
    var id = UUID()
    var day: String
    var plan: String
}
