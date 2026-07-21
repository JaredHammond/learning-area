import Foundation
import Observation

/// One segment of a guided interval session.
struct TimerPhase: Identifiable, Hashable {
    var id = UUID()
    var label: String
    var seconds: Int
    var isHard: Bool = false
}

/// Drives a sequence of `TimerPhase`s: counts each one down, auto-advances with
/// a haptic, and finishes with a success cue. Used for interval walks, run-walk
/// sessions, and the mobility routine.
@Observable
final class IntervalEngine {

    let phases: [TimerPhase]
    let totalSeconds: Int

    private(set) var index = 0
    private(set) var remaining: Int
    private(set) var isRunning = false
    private(set) var isFinished = false

    private var timer: Timer?

    init(phases: [TimerPhase]) {
        self.phases = phases
        self.totalSeconds = phases.reduce(0) { $0 + $1.seconds }
        self.remaining = phases.first?.seconds ?? 0
    }

    deinit { timer?.invalidate() }

    // MARK: Derived state

    var current: TimerPhase? { phases.indices.contains(index) ? phases[index] : nil }
    var next: TimerPhase? { phases.indices.contains(index + 1) ? phases[index + 1] : nil }

    /// Seconds elapsed across the whole session.
    var elapsed: Int {
        let before = phases.prefix(index).reduce(0) { $0 + $1.seconds }
        let inCurrent = (current?.seconds ?? 0) - remaining
        return before + max(0, inCurrent)
    }

    var overallProgress: Double {
        totalSeconds > 0 ? min(1, Double(elapsed) / Double(totalSeconds)) : 0
    }

    var phaseProgress: Double {
        guard let seconds = current?.seconds, seconds > 0 else { return 0 }
        return min(1, Double(seconds - remaining) / Double(seconds))
    }

    var stepLabel: String { "\(min(index + 1, phases.count)) of \(phases.count)" }

    // MARK: Controls

    func start() {
        guard !isFinished, !isRunning else { return }
        isRunning = true
        schedule()
    }

    func pause() {
        isRunning = false
        timer?.invalidate()
        timer = nil
    }

    func toggle() { isRunning ? pause() : start() }

    /// Jump to the next phase immediately.
    func skip() {
        guard !isFinished else { return }
        advance()
        if isRunning { schedule() }
    }

    private func schedule() {
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [weak self] _ in
            self?.tick()
        }
    }

    private func tick() {
        guard isRunning else { return }
        if remaining > 1 {
            remaining -= 1
        } else {
            advance()
        }
    }

    private func advance() {
        if index + 1 < phases.count {
            index += 1
            remaining = phases[index].seconds
            Haptics.phaseChange()
        } else {
            finish()
        }
    }

    private func finish() {
        isRunning = false
        isFinished = true
        remaining = 0
        timer?.invalidate()
        timer = nil
        Haptics.success()
    }
}
