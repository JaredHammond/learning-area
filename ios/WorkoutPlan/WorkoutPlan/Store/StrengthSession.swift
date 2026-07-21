import Foundation
import Observation

/// Live state for a strength workout: per-set completion plus a shared timer
/// used for both rest periods and plank holds (only one active at a time).
@Observable
final class StrengthSession {

    struct Item: Identifiable {
        let id = UUID()
        let groupTitle: String
        let exercise: StrengthExercise
        var done: [Bool]

        var allDone: Bool { !done.isEmpty && done.allSatisfy { $0 } }
        var anyDone: Bool { done.contains(true) }
    }

    private(set) var items: [Item]
    let timer = CountdownTimer()
    let startDate = Date()

    init(groups: [StrengthGroup]) {
        items = groups.flatMap { group in
            group.exercises.map { exercise in
                Item(
                    groupTitle: group.title,
                    exercise: exercise,
                    done: Array(repeating: false, count: max(1, exercise.sets))
                )
            }
        }
    }

    // MARK: - Mutations

    func toggleSet(itemID: UUID, setIndex: Int) {
        guard let i = items.firstIndex(where: { $0.id == itemID }),
              items[i].done.indices.contains(setIndex) else { return }
        items[i].done[setIndex].toggle()
        if items[i].done[setIndex] {
            Haptics.tap()
            startRest(seconds: items[i].exercise.restSeconds)
        }
    }

    /// Start the hold timer for a plank; the caller marks the set done.
    func startHold(for item: Item) {
        guard let seconds = item.exercise.holdSeconds else { return }
        timer.start(label: item.exercise.name, seconds: seconds)
    }

    func startRest(seconds: Int) {
        guard seconds > 0 else { return }
        timer.start(label: "Rest", seconds: seconds)
    }

    // MARK: - Summary

    var completedExercises: Int { items.filter(\.allDone).count }
    var totalExercises: Int { items.count }
    var anyProgress: Bool { items.contains(where: \.anyDone) }

    var summaryDetail: String {
        "\(completedExercises)/\(totalExercises) exercises"
    }

    var elapsedSeconds: Int { Int(Date().timeIntervalSince(startDate)) }
}
