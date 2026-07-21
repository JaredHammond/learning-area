import SwiftUI

/// Sticky bottom bar shown while resting between sets.
struct RestTimerBar: View {
    @Bindable var workout: ActiveWorkout

    private var progress: Double {
        guard workout.restTotal > 0 else { return 0 }
        return Double(workout.restTotal - workout.restRemaining) / Double(workout.restTotal)
    }

    var body: some View {
        VStack(spacing: 8) {
            HStack {
                Image(systemName: "timer")
                VStack(alignment: .leading, spacing: 1) {
                    Text("Rest")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    if let name = workout.restingExerciseName {
                        Text(name)
                            .font(.caption2)
                            .foregroundStyle(.tertiary)
                            .lineLimit(1)
                    }
                }
                Spacer()
                Text(Format.clock(workout.restRemaining))
                    .font(.system(.title, design: .rounded).monospacedDigit())
                    .fontWeight(.bold)
                    .contentTransition(.numericText())
            }

            ProgressView(value: min(1, max(0, progress)))
                .tint(.accentColor)

            HStack(spacing: 10) {
                Button {
                    workout.adjustRest(by: -15)
                } label: {
                    Label("15s", systemImage: "minus")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)

                Button {
                    workout.adjustRest(by: 15)
                } label: {
                    Label("15s", systemImage: "plus")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)

                Button(role: .cancel) {
                    workout.skipRest()
                } label: {
                    Text("Skip")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
            }
            .font(.subheadline)
        }
        .padding()
        .background(.regularMaterial)
    }
}
