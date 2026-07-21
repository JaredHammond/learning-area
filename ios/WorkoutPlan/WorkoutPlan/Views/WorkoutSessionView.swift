import SwiftUI

/// The live workout: log sets, check them off, auto-start rest timers, then
/// finish to save the session to history.
struct WorkoutSessionView: View {
    @Environment(WorkoutStore.self) private var store
    @Environment(\.dismiss) private var dismiss

    @State private var workout: ActiveWorkout
    @State private var showFinishSheet = false
    @State private var showCancelConfirm = false

    init(day: WorkoutDay, previous: WorkoutSession?) {
        _workout = State(initialValue: ActiveWorkout(day: day, previous: previous))
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 16) {
                    ForEach(workout.exercises.indices, id: \.self) { index in
                        ExerciseCard(workout: workout, index: index)
                    }
                }
                .padding()
                .padding(.bottom, 8)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle(workout.dayTitle)
            .navigationBarTitleDisplayMode(.inline)
            .safeAreaInset(edge: .bottom) {
                if workout.isResting {
                    RestTimerBar(workout: workout)
                        .transition(.move(edge: .bottom).combined(with: .opacity))
                }
            }
            .animation(.easeInOut(duration: 0.25), value: workout.isResting)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        if workout.hasAnyCompletedSet {
                            showCancelConfirm = true
                        } else {
                            dismiss()
                        }
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Finish") {
                        showFinishSheet = true
                    }
                    .fontWeight(.semibold)
                    .disabled(!workout.hasAnyCompletedSet)
                }
            }
            .sheet(isPresented: $showFinishSheet) {
                FinishSheet(workout: workout) { session in
                    store.record(session)
                    Haptics.success()
                    dismiss()
                }
            }
            .confirmationDialog(
                "Discard this workout?",
                isPresented: $showCancelConfirm,
                titleVisibility: .visible
            ) {
                Button("Discard", role: .destructive) { dismiss() }
                Button("Keep Going", role: .cancel) { }
            } message: {
                Text("Your logged sets won't be saved.")
            }
        }
    }
}

// MARK: - One exercise's card

private struct ExerciseCard: View {
    @Bindable var workout: ActiveWorkout
    let index: Int

    private var log: ExerciseLog { workout.exercises[index] }

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .firstTextBaseline) {
                Text(log.exerciseName)
                    .font(.headline)
                Spacer()
                Text("Target: \(log.targetReps)")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            // Column headers
            HStack {
                Text("Set").frame(width: 36, alignment: .leading)
                Text("Reps").frame(maxWidth: .infinity)
                Text("Weight").frame(maxWidth: .infinity)
                Text("Done").frame(width: 52)
            }
            .font(.caption)
            .foregroundStyle(.tertiary)

            ForEach($workout.exercises[index].sets) { $set in
                SetRow(set: $set) { nowComplete in
                    if nowComplete {
                        Haptics.tap()
                        workout.startRest(forExerciseAt: index)
                    }
                }
            }

            Button {
                let next = (workout.exercises[index].sets.map(\.setNumber).max() ?? 0) + 1
                let template = workout.exercises[index].sets.last
                workout.exercises[index].sets.append(
                    SetEntry(
                        setNumber: next,
                        reps: template?.reps ?? 0,
                        weight: template?.weight ?? 0
                    )
                )
            } label: {
                Label("Add set", systemImage: "plus.circle")
                    .font(.subheadline)
            }
            .padding(.top, 2)
        }
        .padding()
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
    }
}

// MARK: - One editable set row

private struct SetRow: View {
    @Binding var set: SetEntry
    var onToggle: (Bool) -> Void

    var body: some View {
        HStack(spacing: 8) {
            Text("\(set.setNumber)")
                .font(.body.monospacedDigit())
                .foregroundStyle(.secondary)
                .frame(width: 36, alignment: .leading)

            TextField("0", value: $set.reps, format: .number)
                .keyboardType(.numberPad)
                .multilineTextAlignment(.center)
                .textFieldStyle(.roundedBorder)
                .frame(maxWidth: .infinity)

            TextField("0", value: $set.weight, format: .number)
                .keyboardType(.decimalPad)
                .multilineTextAlignment(.center)
                .textFieldStyle(.roundedBorder)
                .frame(maxWidth: .infinity)

            Button {
                set.completed.toggle()
                onToggle(set.completed)
            } label: {
                Image(systemName: set.completed ? "checkmark.circle.fill" : "circle")
                    .font(.title2)
                    .foregroundStyle(set.completed ? Color.accentColor : Color.secondary)
            }
            .buttonStyle(.plain)
            .frame(width: 52)
        }
        .opacity(set.completed ? 0.65 : 1)
    }
}
