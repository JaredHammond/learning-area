import Foundation
import Observation

/// A single labelled countdown, reused for strength rest periods and plank
/// holds. Only one is active at a time within a screen.
@Observable
final class CountdownTimer {
    private(set) var label: String = ""
    private(set) var total: Int = 0
    private(set) var remaining: Int = 0
    private(set) var isActive = false

    private var timer: Timer?

    deinit { timer?.invalidate() }

    var progress: Double {
        total > 0 ? min(1, Double(total - remaining) / Double(total)) : 0
    }

    func start(label: String, seconds: Int) {
        guard seconds > 0 else { return }
        self.label = label
        total = seconds
        remaining = seconds
        isActive = true
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [weak self] _ in
            self?.tick()
        }
    }

    func add(_ delta: Int) {
        guard isActive else { return }
        remaining = max(0, remaining + delta)
        total = max(total, remaining)
        if remaining == 0 { finish() }
    }

    func stop() {
        finish()
    }

    private func tick() {
        guard remaining > 1 else {
            finish()
            Haptics.timerFinished()
            return
        }
        remaining -= 1
    }

    private func finish() {
        isActive = false
        remaining = 0
        total = 0
        timer?.invalidate()
        timer = nil
    }
}
