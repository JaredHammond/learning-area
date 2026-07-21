import SwiftUI

/// A free walk: a count-up stopwatch with progress toward the week's target.
struct WalkTimerView: View {
    @Environment(WorkoutStore.self) private var store
    @Environment(\.dismiss) private var dismiss

    let targetMinutes: Int

    @State private var stopwatch = Stopwatch()
    @State private var showFinish = false

    private var targetSeconds: Int { targetMinutes * 60 }
    private var progress: Double {
        targetSeconds > 0 ? min(1, Double(stopwatch.elapsed) / Double(targetSeconds)) : 0
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 28) {
                Spacer()

                ZStack {
                    Circle()
                        .stroke(Color.secondary.opacity(0.2), lineWidth: 14)
                    Circle()
                        .trim(from: 0, to: progress)
                        .stroke(Color.accentColor, style: StrokeStyle(lineWidth: 14, lineCap: .round))
                        .rotationEffect(.degrees(-90))
                        .animation(.easeInOut, value: progress)
                    VStack(spacing: 4) {
                        TimeDisplay(seconds: stopwatch.elapsed)
                        Text("target \(targetMinutes) min")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }
                .frame(width: 260, height: 260)
                .padding(.horizontal)

                if stopwatch.elapsed >= targetSeconds && targetSeconds > 0 {
                    Label("Target reached — nice.", systemImage: "checkmark.circle.fill")
                        .foregroundStyle(.green)
                        .font(.headline)
                }

                Spacer()

                Button {
                    stopwatch.toggle()
                } label: {
                    Label(stopwatch.isRunning ? "Pause" : "Resume",
                          systemImage: stopwatch.isRunning ? "pause.fill" : "play.fill")
                        .font(.title3.bold())
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                }
                .buttonStyle(.borderedProminent)
                .padding(.horizontal)
                .padding(.bottom)
            }
            .navigationTitle("Free Walk")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Finish") {
                        stopwatch.pause()
                        showFinish = true
                    }
                    .fontWeight(.semibold)
                    .disabled(stopwatch.elapsed < 1)
                }
            }
            .onAppear { stopwatch.start() }
            .alert("Save this walk?", isPresented: $showFinish) {
                Button("Save") {
                    store.log(
                        kind: .walk,
                        title: "Free Walk",
                        durationSeconds: stopwatch.elapsed,
                        detail: "\(Format.minutes(stopwatch.elapsed)) of \(targetMinutes) min target"
                    )
                    Haptics.success()
                    dismiss()
                }
                Button("Keep Walking", role: .cancel) {
                    stopwatch.start()
                }
            } message: {
                Text("\(Format.minutes(stopwatch.elapsed)) walked. Don't forget 5 min of mobility after.")
            }
        }
    }
}
