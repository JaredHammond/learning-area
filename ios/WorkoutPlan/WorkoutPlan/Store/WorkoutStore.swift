import Foundation
import Observation

/// App-wide state: which program week you're on, and your logged sessions.
/// History is persisted to a JSON file; the current week to UserDefaults.
@Observable
final class WorkoutStore {

    /// Which week of the program you're currently on (1-based).
    var currentWeek: Int {
        didSet { UserDefaults.standard.set(currentWeek, forKey: Self.weekKey) }
    }

    /// Completed sessions, most recent first.
    private(set) var history: [LoggedSession] = []

    private static let weekKey = "currentProgramWeek"
    private let historyURL: URL

    init() {
        let stored = UserDefaults.standard.integer(forKey: Self.weekKey)
        self.currentWeek = stored > 0 ? stored : 1

        let documents = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        self.historyURL = documents.appendingPathComponent("comeback_history.json")
        load()
    }

    // MARK: - Current phase

    var currentPhase: WalkPhase {
        PlanLibrary.walkPhase(forWeek: currentWeek)
    }

    func advanceWeek(by delta: Int) {
        currentWeek = min(max(1, currentWeek + delta), 24)
    }

    // MARK: - Persistence

    private func load() {
        guard let data = try? Data(contentsOf: historyURL) else { return }
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        if let decoded = try? decoder.decode([LoggedSession].self, from: data) {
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

    // MARK: - Logging

    func log(kind: SessionKind, title: String, durationSeconds: Int, detail: String? = nil, notes: String? = nil) {
        let session = LoggedSession(
            kind: kind,
            title: title,
            date: Date(),
            durationSeconds: durationSeconds,
            detail: detail,
            notes: notes
        )
        history.insert(session, at: 0)
        save()
    }

    func delete(at offsets: IndexSet) {
        history.remove(atOffsets: offsets)
        save()
    }

    // MARK: - Weekly stats (calendar week)

    private func inThisWeek(_ session: LoggedSession) -> Bool {
        Calendar.current.isDate(session.date, equalTo: Date(), toGranularity: .weekOfYear)
    }

    var sessionsThisWeek: [LoggedSession] { history.filter(inThisWeek) }

    /// Distinct calendar days with at least one session this week.
    var activeDaysThisWeek: Int {
        let calendar = Calendar.current
        let days = sessionsThisWeek.map { calendar.startOfDay(for: $0.date) }
        return Set(days).count
    }

    var walkMinutesThisWeek: Int {
        sessionsThisWeek.filter { $0.kind.isWalking }.reduce(0) { $0 + $1.minutes }
    }

    var walkCountThisWeek: Int {
        sessionsThisWeek.filter { $0.kind.isWalking }.count
    }

    var strengthCountThisWeek: Int {
        sessionsThisWeek.filter { $0.kind == .strength }.count
    }

    var totalSessions: Int { history.count }
}
