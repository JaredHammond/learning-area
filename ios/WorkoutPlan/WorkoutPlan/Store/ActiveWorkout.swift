import Foundation
import Observation

/// Holds the live state of a workout in progress: the sets being logged and
/// the rest timer. Created when you tap "Start Workout", discarded or saved
/// when you finish.
@Observable
final class ActiveWorkout {

    let dayTitle: String
    let startDate: Date

    /// The exercise logs being filled in, in plan order.
    var exercises: [ExerciseLog]

    /// Rest, in seconds, to use after each exercise's sets (parallel to `exercises`).
    private let restSecondsByIndex: [Int]

    // MARK: - Rest timer state
    var restTotal: Int = 0
    var restRemaining: Int = 0
    /// Name of the exercise the current rest belongs to (for the timer label).
    var restingExerciseName: String?
    private var timer: Timer?

    var isResting: Bool { restRemaining > 0 }

    init(day: WorkoutDay, previous: WorkoutSession?) {
        self.dayTitle = day.title
        self.startDate = Date()
        self.restSecondsByIndex = day.exercises.map(\.restSeconds)

        self.exercises = day.exercises.map { exercise in
            let previousLog = previous?.exercises.first { $0.exerciseName == exercise.name }
            let sets = (1...max(exercise.sets, 1)).map { number -> SetEntry in
                // Pre-fill reps/weight from the matching set last time, so you
                // can just aim to beat it.
                let previousSet = previousLog?.sets.first { $0.setNumber == number }
                return SetEntry(
                    setNumber: number,
                    reps: previousSet?.reps ?? 0,
                    weight: previousSet?.weight ?? 0,
                    completed: false
                )
            }
            return ExerciseLog(
                exerciseName: exercise.name,
                targetReps: exercise.reps,
                sets: sets
            )
        }
    }

    deinit {
        timer?.invalidate()
    }

    // MARK: - Rest timer control

    func startRest(forExerciseAt index: Int) {
        guard restSecondsByIndex.indices.contains(index) else { return }
        let seconds = restSecondsByIndex[index]
        guard seconds > 0 else { return }
        restingExerciseName = exercises[index].exerciseName
        startRest(seconds: seconds)
    }

    func startRest(seconds: Int) {
        restTotal = seconds
        restRemaining = seconds
        scheduleTick()
    }

    func adjustRest(by delta: Int) {
        guard isResting else { return }
        restRemaining = max(0, restRemaining + delta)
        restTotal = max(restTotal, restRemaining)
        if restRemaining == 0 { finishRest() }
    }

    func skipRest() {
        finishRest()
    }

    private func scheduleTick() {
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [weak self] _ in
            guard let self else { return }
            guard self.restRemaining > 0 else {
                self.finishRest()
                return
            }
            self.restRemaining -= 1
            if self.restRemaining == 0 {
                Haptics.timerFinished()
                self.finishRest()
            }
        }
    }

    private func finishRest() {
        timer?.invalidate()
        timer = nil
        restRemaining = 0
        restTotal = 0
        restingExerciseName = nil
    }

    // MARK: - Building the saved session

    /// Whether at least one set has been marked complete.
    var hasAnyCompletedSet: Bool {
        exercises.contains { $0.sets.contains { $0.completed } }
    }

    /// Snapshot the current progress into a savable session.
    func buildSession(notes: String?) -> WorkoutSession {
        let duration = Int(Date().timeIntervalSince(startDate))
        return WorkoutSession(
            dayTitle: dayTitle,
            date: startDate,
            exercises: exercises,
            durationSeconds: duration,
            notes: (notes?.isEmpty == false) ? notes : nil
        )
    }
}
