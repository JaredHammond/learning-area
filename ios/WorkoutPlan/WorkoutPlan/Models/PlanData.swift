import Foundation

// ============================================================================
//  ⭐️  EDIT YOUR WORKOUT PLAN HERE  ⭐️
// ============================================================================
//
//  This is the ONLY file you need to change to make the app use your own
//  program. Everything else (set tracking, rest timer, history) adapts
//  automatically to whatever you put here.
//
//  Structure:
//    TrainingPlan  → the whole program (a name + a list of days)
//      WorkoutDay  → one training session (a title + a list of exercises)
//        Exercise  → one movement
//
//  Exercise fields:
//    name             required. e.g. "Barbell Bench Press"
//    sets             required. number of working sets, e.g. 3
//    reps             required. text, so ranges work: "5", "8-12", "AMRAP"
//    notes            optional. a cue or tip shown under the exercise
//    suggestedWeight  optional. e.g. "bodyweight", "RPE 8", "60kg"
//    restSeconds      optional (default 90). rest timer length after each set
//
//  The placeholder below is a balanced 4-day Upper/Lower split. Replace the
//  days and exercises with your plan, then re-run the app.
// ============================================================================

enum PlanLibrary {
    static let currentPlan = TrainingPlan(
        name: "Upper / Lower Split",
        summary: "4 days per week. Alternate Upper and Lower days with at least one rest day between repeats. Aim to add a small amount of weight or a rep each week.",
        days: [
            // ----------------------------------------------------------------
            WorkoutDay(
                title: "Upper A",
                subtitle: "Strength focus",
                exercises: [
                    Exercise(name: "Barbell Bench Press", sets: 4, reps: "5",
                             notes: "Controlled descent, drive through the floor.",
                             suggestedWeight: "RPE 8", restSeconds: 150),
                    Exercise(name: "Barbell Row", sets: 4, reps: "6-8",
                             notes: "Keep torso stable, pull to lower chest.",
                             restSeconds: 120),
                    Exercise(name: "Seated Shoulder Press", sets: 3, reps: "8-10",
                             restSeconds: 90),
                    Exercise(name: "Lat Pulldown", sets: 3, reps: "10-12",
                             restSeconds: 90),
                    Exercise(name: "Incline Dumbbell Curl", sets: 3, reps: "12-15",
                             restSeconds: 60),
                    Exercise(name: "Triceps Rope Pushdown", sets: 3, reps: "12-15",
                             restSeconds: 60),
                ]
            ),
            // ----------------------------------------------------------------
            WorkoutDay(
                title: "Lower A",
                subtitle: "Squat focus",
                exercises: [
                    Exercise(name: "Barbell Back Squat", sets: 4, reps: "5",
                             notes: "Brace hard, break at hips and knees together.",
                             suggestedWeight: "RPE 8", restSeconds: 180),
                    Exercise(name: "Romanian Deadlift", sets: 3, reps: "8-10",
                             notes: "Soft knees, push hips back, feel the hamstrings.",
                             restSeconds: 120),
                    Exercise(name: "Leg Press", sets: 3, reps: "10-12",
                             restSeconds: 90),
                    Exercise(name: "Seated Leg Curl", sets: 3, reps: "12-15",
                             restSeconds: 60),
                    Exercise(name: "Standing Calf Raise", sets: 4, reps: "12-15",
                             notes: "Full stretch at the bottom, pause at the top.",
                             restSeconds: 60),
                    Exercise(name: "Hanging Knee Raise", sets: 3, reps: "12-15",
                             restSeconds: 60),
                ]
            ),
            // ----------------------------------------------------------------
            WorkoutDay(
                title: "Upper B",
                subtitle: "Hypertrophy focus",
                exercises: [
                    Exercise(name: "Incline Dumbbell Press", sets: 4, reps: "8-10",
                             restSeconds: 120),
                    Exercise(name: "Pull-Up", sets: 4, reps: "AMRAP",
                             notes: "Add weight once you can do 12+ clean reps.",
                             suggestedWeight: "bodyweight", restSeconds: 120),
                    Exercise(name: "Dumbbell Lateral Raise", sets: 4, reps: "12-15",
                             notes: "Lead with the elbows, no swinging.",
                             restSeconds: 60),
                    Exercise(name: "Chest-Supported Row", sets: 3, reps: "10-12",
                             restSeconds: 90),
                    Exercise(name: "Cable Fly", sets: 3, reps: "12-15",
                             restSeconds: 60),
                    Exercise(name: "Hammer Curl", sets: 3, reps: "10-12",
                             restSeconds: 60),
                ]
            ),
            // ----------------------------------------------------------------
            WorkoutDay(
                title: "Lower B",
                subtitle: "Deadlift focus",
                exercises: [
                    Exercise(name: "Conventional Deadlift", sets: 3, reps: "3-5",
                             notes: "Reset each rep, keep the bar close.",
                             suggestedWeight: "RPE 8", restSeconds: 210),
                    Exercise(name: "Front Squat", sets: 3, reps: "6-8",
                             notes: "Elbows high, stay tall.",
                             restSeconds: 150),
                    Exercise(name: "Walking Lunge", sets: 3, reps: "10-12",
                             notes: "Per leg. Long strides for glutes.",
                             restSeconds: 90),
                    Exercise(name: "Leg Extension", sets: 3, reps: "12-15",
                             restSeconds: 60),
                    Exercise(name: "Seated Calf Raise", sets: 4, reps: "15-20",
                             restSeconds: 45),
                    Exercise(name: "Cable Crunch", sets: 3, reps: "12-15",
                             restSeconds: 60),
                ]
            ),
        ]
    )
}
