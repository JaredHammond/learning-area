import SwiftUI

/// The "Strength" tab: the routine overview and a button to start tracking.
struct StrengthView: View {
    @State private var showSession = false
    @State private var showMobility = false

    var body: some View {
        NavigationStack {
            List {
                Section {
                    Text("3×/week on non-consecutive days, ~15–20 min. A resistance band makes half of these better.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                ForEach(PlanLibrary.strengthGroups) { group in
                    Section {
                        ForEach(group.exercises) { exercise in
                            ExercisePreview(exercise: exercise)
                        }
                    } header: {
                        Text(group.title)
                    } footer: {
                        if let blurb = group.blurb {
                            Text(blurb)
                        }
                    }
                }

                Section {
                    Button {
                        showMobility = true
                    } label: {
                        Label("Mobility routine (5 min)", systemImage: "figure.cooldown")
                    }
                }
            }
            .navigationTitle("Strength")
            .safeAreaInset(edge: .bottom) {
                StartButton(title: "Start Strength Session") { showSession = true }
                    .padding()
                    .background(.bar)
            }
            .fullScreenCover(isPresented: $showSession) {
                StrengthSessionView()
            }
            .sheet(isPresented: $showMobility) {
                MobilityView()
            }
        }
    }
}

private struct ExercisePreview: View {
    let exercise: StrengthExercise

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text(exercise.name)
                    .font(.headline)
                Spacer()
                Text("\(exercise.sets) × \(exercise.detail)")
                    .font(.subheadline.monospacedDigit())
                    .foregroundStyle(.secondary)
            }
            if let notes = exercise.notes {
                Text(notes)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
            if let progression = exercise.progression {
                Label(progression, systemImage: "arrow.up.forward")
                    .font(.caption)
                    .foregroundStyle(.tint)
            }
        }
        .padding(.vertical, 2)
    }
}

#Preview {
    StrengthView()
        .environment(WorkoutStore())
}
