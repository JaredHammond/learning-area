import SwiftUI

/// Full breakdown of one saved workout.
struct HistoryDetailView: View {
    let session: WorkoutSession

    var body: some View {
        List {
            Section {
                LabeledContent("Date", value: Format.dayTimeFormatter.string(from: session.date))
                LabeledContent("Completed sets", value: "\(session.totalCompletedSets)")
                if session.totalVolume > 0 {
                    LabeledContent("Total volume", value: Format.weight(session.totalVolume))
                }
                if let duration = Format.duration(session.durationSeconds) {
                    LabeledContent("Duration", value: duration)
                }
            }

            if let notes = session.notes {
                Section("Notes") {
                    Text(notes)
                }
            }

            ForEach(session.exercises) { exercise in
                Section(exercise.exerciseName) {
                    ForEach(exercise.sets) { set in
                        HStack {
                            Text("Set \(set.setNumber)")
                                .foregroundStyle(.secondary)
                            Spacer()
                            if set.completed {
                                Text("\(set.reps) reps")
                                if set.weight > 0 {
                                    Text("× \(Format.weight(set.weight))")
                                        .foregroundStyle(.secondary)
                                }
                            } else {
                                Text("skipped")
                                    .font(.subheadline)
                                    .foregroundStyle(.tertiary)
                            }
                        }
                        .font(.body.monospacedDigit())
                    }
                }
            }
        }
        .navigationTitle(session.dayTitle)
        .navigationBarTitleDisplayMode(.inline)
    }
}
