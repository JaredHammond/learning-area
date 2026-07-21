import Foundation
import Observation

/// A simple count-up timer for free walks. Tracks elapsed seconds and keeps
/// running correctly even if the tick is briefly delayed (uses wall-clock).
@Observable
final class Stopwatch {
    private(set) var elapsed: Int = 0
    private(set) var isRunning = false

    private var timer: Timer?
    private var accumulated: TimeInterval = 0
    private var startedAt: Date?

    deinit { timer?.invalidate() }

    func start() {
        guard !isRunning else { return }
        isRunning = true
        startedAt = Date()
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: 0.5, repeats: true) { [weak self] _ in
            self?.refresh()
        }
    }

    func pause() {
        guard isRunning else { return }
        refresh()
        accumulated = totalInterval
        startedAt = nil
        isRunning = false
        timer?.invalidate()
        timer = nil
    }

    func toggle() { isRunning ? pause() : start() }

    private var totalInterval: TimeInterval {
        accumulated + (startedAt.map { Date().timeIntervalSince($0) } ?? 0)
    }

    private func refresh() {
        elapsed = Int(totalInterval)
    }
}
