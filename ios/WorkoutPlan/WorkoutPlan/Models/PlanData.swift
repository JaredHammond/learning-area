import Foundation

// ============================================================================
//  ⭐️  YOUR PLAN LIVES HERE  ⭐️
// ============================================================================
//
//  This file encodes the "Beginner Comeback Plan" — a walking-first,
//  injury-aware program. Edit the values below to tweak targets, exercises,
//  timings, or the weekly schedule; the rest of the app adapts automatically.
// ============================================================================

enum PlanLibrary {

    // MARK: Header

    static let programName = "Beginner Comeback Plan"
    static let tagline = "Walking-first, injury-aware, built to get you back to running."

    /// The single most important rule — shown prominently in the app.
    static let goldenRule =
        "If the outside of your knee (IT band) hurts during or in the 24 hours after a session, you did too much. Back off one step and rebuild. Pain is the throttle."

    static let constraints: [String] = [
        "IT band → the fix is hip/glute strength, not stretching the band. Gradual return, no early downhill running.",
        "Tailbone / coccyx → every core move is done lying down or on hands & knees. No sit-ups or crunches.",
        "Deconditioned → start almost embarrassingly easy on purpose. Consistency beats intensity for the first month.",
        "Goal: triglycerides + LDL down, then run again → walking is the aerobic engine; strength is the insurance policy.",
    ]

    static let goalNote =
        "Consistent brisk walking 5×/week is enough on its own to move your lipid panel. Running is the reward, not the requirement. Give it 8–12 weeks before the next lipid panel."

    /// The full program runs 8 structured weeks, then continues with run-walk.
    static let totalProgramWeeks = 8

    // MARK: Walking progression

    static let walkPhases: [WalkPhase] = [
        WalkPhase(startWeek: 1, endWeek: 2, title: "Base",
                  prescription: "15–20 min, easy pace, 4×/week",
                  targetMinutes: 20,
                  notes: "Just build the habit. Flat ground.",
                  hasIntervals: false),
        WalkPhase(startWeek: 3, endWeek: 4, title: "Build",
                  prescription: "25–30 min, 4–5×/week, last 5 min brisk",
                  targetMinutes: 30,
                  notes: "Add gentle brisk finishes.",
                  hasIntervals: false),
        WalkPhase(startWeek: 5, endWeek: 6, title: "Brisk",
                  prescription: "30–40 min, include 5 × (2 min brisk / 2 min easy)",
                  targetMinutes: 40,
                  notes: "Real aerobic load — this is where triglycerides move. Gentle inclines, NOT steep downhills.",
                  hasIntervals: true),
        WalkPhase(startWeek: 7, endWeek: 8, title: "Run prep",
                  prescription: "35–45 min brisk, plus 1 hill-walk day",
                  targetMinutes: 45,
                  notes: "If glutes/knee feel solid, you're ready for the run-walk intervals.",
                  hasIntervals: true),
    ]

    static func walkPhase(forWeek week: Int) -> WalkPhase {
        if let match = walkPhases.first(where: { $0.contains(week: week) }) {
            return match
        }
        // Weeks beyond the table stay in the final (run-prep) phase.
        return week < (walkPhases.first?.startWeek ?? 1)
            ? walkPhases[0]
            : walkPhases[walkPhases.count - 1]
    }

    // MARK: Strength routine (3×/week, non-consecutive days, 15–20 min)

    static let strengthGroups: [StrengthGroup] = [
        StrengthGroup(
            title: "A. Glutes & Hips",
            blurb: "The IT band fix. Weak/underused glute medius lets the knee cave — these wake it up.",
            exercises: [
                StrengthExercise(
                    name: "Glute Bridges", sets: 2, detail: "12 reps",
                    notes: "Knees bent, feet flat. Drive hips up, squeeze glutes, pause 2 sec at top. Tailbone-safe — it's lifted off the floor.",
                    progression: "Progress to single-leg when 12 is easy.",
                    restSeconds: 45),
                StrengthExercise(
                    name: "Clamshells", sets: 2, detail: "15 each side", perSide: true,
                    notes: "On your side, knees bent 90°, heels together. Open the top knee like a clam without rolling your hips back. THE glute-med move.",
                    progression: "Add a band above the knees.",
                    restSeconds: 45),
                StrengthExercise(
                    name: "Side-Lying Leg Raises", sets: 2, detail: "12 each side", perSide: true,
                    notes: "Bottom leg bent, raise the straight top leg to ~45°. Slow down on the way back.",
                    restSeconds: 45),
                StrengthExercise(
                    name: "Lateral Band Walks", sets: 2, detail: "10 steps each way", perSide: true,
                    notes: "Band above knees, half-squat, step sideways keeping tension. \"Monster walks.\"",
                    progression: "Add once the others feel easy — usually week 2–3.",
                    restSeconds: 45),
            ]
        ),
        StrengthGroup(
            title: "B. Core & Trunk",
            blurb: "Tailbone-safe only — lying down or face-down, zero coccyx load.",
            exercises: [
                StrengthExercise(
                    name: "Dead Bugs", sets: 2, detail: "8 each side", perSide: true,
                    notes: "On back, arms up, knees up at 90°. Lower opposite arm & leg slowly, keeping your low back pressed flat.",
                    restSeconds: 45),
                StrengthExercise(
                    name: "Bird Dogs", sets: 2, detail: "8 each side", perSide: true,
                    notes: "On hands & knees, extend opposite arm & leg, hold 3 sec, stay level (don't let your hips twist).",
                    restSeconds: 45),
                StrengthExercise(
                    name: "Forearm Plank", sets: 2, detail: "20–40 sec",
                    holdSeconds: 30,
                    notes: "Straight line head to heels, squeeze glutes. Face-down = zero tailbone load.",
                    restSeconds: 45),
                StrengthExercise(
                    name: "Side Plank (from knees)", sets: 2, detail: "15–20 sec each side",
                    holdSeconds: 20, perSide: true,
                    notes: "Start from the knees. Doubles as hip stability.",
                    restSeconds: 45),
            ]
        ),
    ]

    // MARK: Mobility (after every walk, ~5 min)

    static let mobility: [MobilityMove] = [
        MobilityMove(name: "Foam Roll Outer Thigh & Glute", seconds: 45, perSide: true,
                     detail: "The TFL/glute area — NOT directly on the bony IT band."),
        MobilityMove(name: "Standing Hip-Flexor Stretch", seconds: 30, perSide: true),
        MobilityMove(name: "Figure-4 / Piriformis Stretch", seconds: 30, perSide: true,
                     detail: "Lying on back, ankle over opposite knee."),
        MobilityMove(name: "Calf Stretch", seconds: 30, perSide: true,
                     detail: "Against a wall."),
    ]

    // MARK: Sample week (~week 3 onward)

    static let sampleWeek: [ScheduleDay] = [
        ScheduleDay(day: "Mon", plan: "Walk 25–30 min + strength (A+B) + mobility"),
        ScheduleDay(day: "Tue", plan: "Walk 25 min (or water-walk) + mobility"),
        ScheduleDay(day: "Wed", plan: "Strength (A+B) — no walk, or short easy walk"),
        ScheduleDay(day: "Thu", plan: "Walk 30 min brisk finish + mobility"),
        ScheduleDay(day: "Fri", plan: "Strength (A+B) + mobility"),
        ScheduleDay(day: "Sat", plan: "Longer walk 35–40 min (your \"big\" aerobic day)"),
        ScheduleDay(day: "Sun", plan: "Rest, or gentle water walk / stroll"),
    ]

    // MARK: Run-walk ladder (week 8+, every other day at most)

    static let runWalkLevels: [RunWalkLevel] = [
        RunWalkLevel(id: 1, runSeconds: 60,  walkSeconds: 120, rounds: 8,
                     label: "1 min run / 2 min walk × 8"),
        RunWalkLevel(id: 2, runSeconds: 60,  walkSeconds: 90,  rounds: 8,
                     label: "1 min run / 90 sec walk × 8"),
        RunWalkLevel(id: 3, runSeconds: 120, walkSeconds: 60,  rounds: 6,
                     label: "2 min run / 1 min walk × 6"),
    ]

    static let runWalkRules: [String] = [
        "Only progress if the outside of your knee is pain-free for the full 24 hrs after.",
        "Avoid downhill running early — descending is the worst aggravator.",
        "If the knee flares mid-run, stop and walk home. Dropping back one level for a week is normal, not failure.",
    ]

    // MARK: - Timer phase builders

    /// Brisk/easy interval walk for weeks 5–6: warm-up, then 5×(2 min brisk / 2 min easy).
    static func intervalWalkPhases() -> [TimerPhase] {
        var phases: [TimerPhase] = [
            TimerPhase(label: "Easy warm-up", seconds: 5 * 60, isHard: false)
        ]
        for _ in 0..<5 {
            phases.append(TimerPhase(label: "Brisk", seconds: 2 * 60, isHard: true))
            phases.append(TimerPhase(label: "Easy", seconds: 2 * 60, isHard: false))
        }
        phases.append(TimerPhase(label: "Easy cool-down", seconds: 5 * 60, isHard: false))
        return phases
    }

    /// Run-walk session: 5 min warm-up walk, N rounds of run/walk, 5 min cool-down walk.
    static func runWalkPhases(level: RunWalkLevel) -> [TimerPhase] {
        var phases: [TimerPhase] = [
            TimerPhase(label: "Brisk-walk warm-up", seconds: 5 * 60, isHard: false)
        ]
        for _ in 0..<level.rounds {
            phases.append(TimerPhase(label: "Run", seconds: level.runSeconds, isHard: true))
            phases.append(TimerPhase(label: "Walk", seconds: level.walkSeconds, isHard: false))
        }
        phases.append(TimerPhase(label: "Walk cool-down", seconds: 5 * 60, isHard: false))
        return phases
    }

    /// Guided mobility routine built from the mobility moves (per-side runs twice).
    static func mobilityPhases() -> [TimerPhase] {
        var phases: [TimerPhase] = []
        for move in mobility {
            if move.perSide {
                phases.append(TimerPhase(label: "\(move.name) — left", seconds: move.seconds, isHard: false))
                phases.append(TimerPhase(label: "\(move.name) — right", seconds: move.seconds, isHard: false))
            } else {
                phases.append(TimerPhase(label: move.name, seconds: move.seconds, isHard: false))
            }
        }
        return phases
    }
}
