import SwiftUI

/// Preview of a single day with a "Start Workout" button.
struct DayDetailView: View {
    @Environment(WorkoutStore.self) private var store
    let day: WorkoutDay

    @State private var isWorkoutActive = false

    var body: some View {
        List {
            if let subtitle = day.subtitle {
                Section {
                    Text(subtitle)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }

            Section("Exercises") {
                ForEach(day.exercises) { exercise in
                    ExercisePreviewRow(
                        exercise: exercise,
                        lastLog: store.lastLog(dayTitle: day.title, exerciseName: exercise.name)
                    )
                }
            }
        }
        .navigationTitle(day.title)
        .navigationBarTitleDisplayMode(.inline)
        .safeAreaInset(edge: .bottom) {
            Button {
                Haptics.tap()
                isWorkoutActive = true
            } label: {
                Text("Start Workout")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 6)
            }
            .buttonStyle(.borderedProminent)
            .padding()
            .background(.bar)
        }
        .fullScreenCover(isPresented: $isWorkoutActive) {
            WorkoutSessionView(
                day: day,
                previous: store.lastSession(dayTitle: day.title)
            )
        }
    }
}

private struct ExercisePreviewRow: View {
    let exercise: Exercise
    let lastLog: ExerciseLog?

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text(exercise.name)
                    .font(.headline)
                Spacer()
                Text("\(exercise.sets) × \(exercise.reps)")
                    .font(.subheadline.monospacedDigit())
                    .foregroundStyle(.secondary)
            }

            if let suggested = exercise.suggestedWeight {
                Text(suggested)
                    .font(.caption)
                    .foregroundStyle(.tertiary)
            }

            if let notes = exercise.notes {
                Text(notes)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            HStack(spacing: 12) {
                Label("\(Format.clock(exercise.restSeconds)) rest", systemImage: "timer")
                if let lastLog, lastLog.topWeight > 0 {
                    Label("Last: \(Format.weight(lastLog.topWeight))", systemImage: "arrow.up.right")
                }
            }
            .font(.caption2)
            .foregroundStyle(.tertiary)
        }
        .padding(.vertical, 2)
    }
}
