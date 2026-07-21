import Foundation

// MARK: - History (what you actually did)
//
// These types are self-contained snapshots of a completed workout. They copy
// the exercise names and targets by value so that history stays intact even if
// the plan is later edited.

/// One logged set: the reps and weight you actually performed.
struct SetEntry: Identifiable, Codable, Hashable {
    var id = UUID()
    var setNumber: Int
    var reps: Int
    var weight: Double
    var completed: Bool

    init(setNumber: Int, reps: Int = 0, weight: Double = 0, completed: Bool = false) {
        self.setNumber = setNumber
        self.reps = reps
        self.weight = weight
        self.completed = completed
    }
}

/// All the sets logged for one exercise during a session.
struct ExerciseLog: Identifiable, Codable, Hashable {
    var id = UUID()
    var exerciseName: String
    var targetReps: String
    var sets: [SetEntry]

    /// Sum of reps × weight across completed sets — a simple "volume" metric.
    var volume: Double {
        sets.filter(\.completed).reduce(0) { $0 + Double($1.reps) * $1.weight }
    }

    var completedSetCount: Int {
        sets.filter(\.completed).count
    }

    /// Heaviest weight lifted on any completed set.
    var topWeight: Double {
        sets.filter(\.completed).map(\.weight).max() ?? 0
    }
}

/// A finished workout, saved to history.
struct WorkoutSession: Identifiable, Codable, Hashable {
    var id = UUID()
    var dayTitle: String
    var date: Date
    var exercises: [ExerciseLog]
    var durationSeconds: Int?
    var notes: String?

    var totalVolume: Double {
        exercises.reduce(0) { $0 + $1.volume }
    }

    var totalCompletedSets: Int {
        exercises.reduce(0) { $0 + $1.completedSetCount }
    }
}
