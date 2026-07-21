import SwiftUI

/// A guided, auto-advancing interval session. Reused for the brisk/easy
/// interval walk, the run-walk return, and the mobility routine.
struct IntervalSessionView: View {
    @Environment(WorkoutStore.self) private var store
    @Environment(\.dismiss) private var dismiss

    let title: String
    let subtitle: String
    let kind: SessionKind
    @State private var engine: IntervalEngine

    @State private var showQuit = false

    init(title: String, subtitle: String, kind: SessionKind, phases: [TimerPhase]) {
        self.title = title
        self.subtitle = subtitle
        self.kind = kind
        _engine = State(initialValue: IntervalEngine(phases: phases))
    }

    private var accent: Color {
        (engine.current?.isHard ?? false) ? .orange : .accentColor
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Spacer()

                Text(engine.isFinished ? "Done" : (engine.current?.label ?? ""))
                    .font(.title.bold())
                    .multilineTextAlignment(.center)
                    .foregroundStyle(accent)
                    .padding(.horizontal)

                ZStack {
                    Circle()
                        .stroke(Color.secondary.opacity(0.2), lineWidth: 14)
                    Circle()
                        .trim(from: 0, to: engine.phaseProgress)
                        .stroke(accent, style: StrokeStyle(lineWidth: 14, lineCap: .round))
                        .rotationEffect(.degrees(-90))
                        .animation(.linear(duration: 0.25), value: engine.phaseProgress)
                    VStack(spacing: 4) {
                        TimeDisplay(seconds: engine.isFinished ? 0 : engine.remaining)
                        if !engine.isFinished {
                            Text("step \(engine.stepLabel)")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
                .frame(width: 260, height: 260)

                if let next = engine.next, !engine.isFinished {
                    Text("Next: \(next.label) · \(Format.clock(next.seconds))")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                ProgressView(value: engine.overallProgress)
                    .tint(accent)
                    .padding(.horizontal)

                Spacer()

                controls
                    .padding(.horizontal)
                    .padding(.bottom)
            }
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close") {
                        if engine.isFinished { dismiss() } else { showQuit = true }
                    }
                }
            }
            .onAppear { engine.start() }
            .onChange(of: engine.isFinished) { _, finished in
                if finished { logSession() }
            }
            .alert("Leave this session?", isPresented: $showQuit) {
                Button("Save & leave") {
                    logSession()
                    dismiss()
                }
                Button("Discard", role: .destructive) { dismiss() }
                Button("Keep Going", role: .cancel) { }
            } message: {
                Text("You're \(Int(engine.overallProgress * 100))% through.")
            }
        }
    }

    private var controls: some View {
        HStack(spacing: 12) {
            if engine.isFinished {
                Button {
                    dismiss()
                } label: {
                    Label("Finish", systemImage: "checkmark")
                        .font(.title3.bold())
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                }
                .buttonStyle(.borderedProminent)
            } else {
                Button {
                    engine.toggle()
                } label: {
                    Label(engine.isRunning ? "Pause" : "Resume",
                          systemImage: engine.isRunning ? "pause.fill" : "play.fill")
                        .font(.title3.bold())
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                }
                .buttonStyle(.borderedProminent)

                Button {
                    engine.skip()
                } label: {
                    Label("Skip", systemImage: "forward.fill")
                        .font(.title3)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                }
                .buttonStyle(.bordered)
            }
        }
    }

    private func logSession() {
        // Guard against double logging (finish + explicit save).
        guard !hasLogged else { return }
        hasLogged = true
        store.log(
            kind: kind,
            title: title,
            durationSeconds: engine.elapsed,
            detail: subtitle
        )
    }

    @State private var hasLogged = false
}
