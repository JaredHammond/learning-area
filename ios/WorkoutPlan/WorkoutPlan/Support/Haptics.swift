import Foundation
#if canImport(UIKit)
import UIKit
import AudioToolbox
#endif

/// Small wrapper for haptic + sound feedback. No-ops on platforms without UIKit.
enum Haptics {

    static func tap() {
        #if canImport(UIKit)
        let generator = UIImpactFeedbackGenerator(style: .light)
        generator.impactOccurred()
        #endif
    }

    static func success() {
        #if canImport(UIKit)
        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(.success)
        #endif
    }

    /// Fired when the rest timer reaches zero: a strong haptic plus a short tone.
    static func timerFinished() {
        #if canImport(UIKit)
        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(.warning)
        // System sound 1013 is a short, pleasant alert tone.
        AudioServicesPlaySystemSound(1013)
        #endif
    }

    /// Fired when an interval session advances to the next phase.
    static func phaseChange() {
        #if canImport(UIKit)
        let generator = UIImpactFeedbackGenerator(style: .rigid)
        generator.impactOccurred()
        AudioServicesPlaySystemSound(1113)
        #endif
    }
}
