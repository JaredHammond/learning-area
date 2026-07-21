import Foundation

// MARK: - Plan definition
//
// These types describe the *program* itself (what you're supposed to do).
// They are separate from the *history* types (what you actually did), which
// live in History.swift.
//
// To change the workout, you only need to edit `PlanData.swift`.

/// A single exercise within a workout day.
struct Exercise: Identifiable, Codable, Hashable {
    var id = UUID()
    /// Display name, e.g. "Barbell Back Squat".
    var name: String
    /// Number of working sets.
    var sets: Int
    /// Target rep count or range as text, e.g. "5", "8-12", "AMRAP".
    var reps: String
    /// Optional coaching note shown under the exercise.
    var notes: String?
    /// Optional starting-weight hint, e.g. "bodyweight", "60% 1RM".
    var suggestedWeight: String?
    /// Rest between sets, in seconds. Drives the built-in rest timer.
    var restSeconds: Int

    init(
        name: String,
        sets: Int,
        reps: String,
        notes: String? = nil,
        suggestedWeight: String? = nil,
        restSeconds: Int = 90
    ) {
        self.name = name
        self.sets = sets
        self.reps = reps
        self.notes = notes
        self.suggestedWeight = suggestedWeight
        self.restSeconds = restSeconds
    }
}

/// A workout day / training session template (e.g. "Upper A").
struct WorkoutDay: Identifiable, Codable, Hashable {
    var id = UUID()
    var title: String
    var subtitle: String?
    var exercises: [Exercise]

    init(title: String, subtitle: String? = nil, exercises: [Exercise]) {
        self.title = title
        self.subtitle = subtitle
        self.exercises = exercises
    }

    /// Total number of working sets across the day.
    var totalSets: Int {
        exercises.reduce(0) { $0 + $1.sets }
    }
}

/// A complete training program made up of workout days.
struct TrainingPlan: Identifiable, Codable, Hashable {
    var id = UUID()
    var name: String
    var summary: String?
    var days: [WorkoutDay]

    init(name: String, summary: String? = nil, days: [WorkoutDay]) {
        self.name = name
        self.summary = summary
        self.days = days
    }
}
