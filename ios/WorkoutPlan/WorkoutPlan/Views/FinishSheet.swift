import SwiftUI

/// Summary + optional note shown when finishing a workout.
struct FinishSheet: View {
    @Environment(\.dismiss) private var dismiss
    let workout: ActiveWorkout
    var onSave: (WorkoutSession) -> Void

    @State private var notes: String = ""

    private var completedSets: Int {
        workout.exercises.reduce(0) { $0 + $1.completedSetCount }
    }

    private var totalVolume: Double {
        workout.exercises.reduce(0) { $0 + $1.volume }
    }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    LabeledContent("Completed sets", value: "\(completedSets)")
                    if totalVolume > 0 {
                        LabeledContent("Total volume", value: Format.weight(totalVolume))
                    }
                    let elapsed = Int(Date().timeIntervalSince(workout.startDate))
                    if let duration = Format.duration(elapsed) {
                        LabeledContent("Duration", value: duration)
                    }
                }

                Section("Notes (optional)") {
                    TextField("How did it feel?", text: $notes, axis: .vertical)
                        .lineLimit(2...5)
                }
            }
            .navigationTitle("Finish Workout")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Back") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        onSave(workout.buildSession(notes: notes))
                    }
                    .fontWeight(.semibold)
                }
            }
        }
    }
}
