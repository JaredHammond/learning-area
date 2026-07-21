import Foundation
import Observation

/// App-wide state: the active plan and the saved workout history.
/// History is persisted to a JSON file in the app's Documents directory.
@Observable
final class WorkoutStore {

    /// The program being followed. Loaded from `PlanLibrary`.
    var plan: TrainingPlan

    /// Completed workouts, most recent first.
    private(set) var history: [WorkoutSession] = []

    private let historyURL: URL

    init() {
        self.plan = PlanLibrary.currentPlan
        let documents = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        self.historyURL = documents.appendingPathComponent("workout_history.json")
        load()
    }

    // MARK: - Persistence

    private func load() {
        guard let data = try? Data(contentsOf: historyURL) else { return }
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        if let decoded = try? decoder.decode([WorkoutSession].self, from: data) {
            history = decoded.sorted { $0.date > $1.date }
        }
    }

    private func save() {
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .iso8601
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        if let data = try? encoder.encode(history) {
            try? data.write(to: historyURL, options: [.atomic])
        }
    }

    // MARK: - Mutations

    func record(_ session: WorkoutSession) {
        history.insert(session, at: 0)
        history.sort { $0.date > $1.date }
        save()
    }

    func delete(_ session: WorkoutSession) {
        history.removeAll { $0.id == session.id }
        save()
    }

    func delete(at offsets: IndexSet) {
        history.remove(atOffsets: offsets)
        save()
    }

    // MARK: - Lookups (used to pre-fill the next session from your last one)

    /// The most recent completed session for a given day title.
    func lastSession(dayTitle: String) -> WorkoutSession? {
        history.first { $0.dayTitle == dayTitle }
    }

    /// The most recent log for a specific exercise on a given day.
    func lastLog(dayTitle: String, exerciseName: String) -> ExerciseLog? {
        lastSession(dayTitle: dayTitle)?.exercises.first { $0.exerciseName == exerciseName }
    }

    // MARK: - Simple stats for the History tab header

    var totalWorkouts: Int { history.count }

    var thisWeekCount: Int {
        let calendar = Calendar.current
        let now = Date()
        return history.filter {
            calendar.isDate($0.date, equalTo: now, toGranularity: .weekOfYear)
        }.count
    }
}
