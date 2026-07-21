import SwiftUI

/// Live strength tracking: check sets off, auto-rest between them, and run a
/// hold timer for planks.
struct StrengthSessionView: View {
    @Environment(WorkoutStore.self) private var store
    @Environment(\.dismiss) private var dismiss

    @State private var session = StrengthSession(groups: PlanLibrary.strengthGroups)
    @State private var showFinish = false
    @State private var showQuit = false

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 16) {
                    ForEach(session.items) { item in
                        ExerciseCard(session: session, item: item)
                    }
                }
                .padding()
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Strength")
            .navigationBarTitleDisplayMode(.inline)
            .safeAreaInset(edge: .bottom) {
                if session.timer.isActive {
                    TimerBar(timer: session.timer)
                        .transition(.move(edge: .bottom).combined(with: .opacity))
                }
            }
            .animation(.easeInOut(duration: 0.25), value: session.timer.isActive)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        session.anyProgress ? (showQuit = true) : dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Finish") { showFinish = true }
                        .fontWeight(.semibold)
                        .disabled(!session.anyProgress)
                }
            }
            .alert("Save this session?", isPresented: $showFinish) {
                Button("Save") {
                    store.log(
                        kind: .strength,
                        title: "Strength (A+B)",
                        durationSeconds: session.elapsedSeconds,
                        detail: session.summaryDetail
                    )
                    Haptics.success()
                    dismiss()
                }
                Button("Keep Going", role: .cancel) { }
            } message: {
                Text("\(session.summaryDetail) completed.")
            }
            .confirmationDialog("Discard this session?", isPresented: $showQuit, titleVisibility: .visible) {
                Button("Discard", role: .destructive) { dismiss() }
                Button("Keep Going", role: .cancel) { }
            }
        }
    }
}

// MARK: - Exercise card

private struct ExerciseCard: View {
    let session: StrengthSession
    let item: StrengthSession.Item

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(item.groupTitle)
                .font(.caption)
                .foregroundStyle(.tint)

            HStack(alignment: .firstTextBaseline) {
                Text(item.exercise.name)
                    .font(.headline)
                Spacer()
                Text(item.exercise.detail)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            if let notes = item.exercise.notes {
                Text(notes)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }

            // Set toggles
            HStack(spacing: 12) {
                ForEach(Array(item.done.enumerated()), id: \.offset) { index, done in
                    Button {
                        session.toggleSet(itemID: item.id, setIndex: index)
                    } label: {
                        VStack(spacing: 4) {
                            Image(systemName: done ? "checkmark.circle.fill" : "circle")
                                .font(.title)
                                .foregroundStyle(done ? Color.accentColor : Color.secondary)
                            Text("Set \(index + 1)")
                                .font(.caption2)
                                .foregroundStyle(.secondary)
                        }
                    }
                    .buttonStyle(.plain)
                }
                Spacer()
            }

            if item.exercise.isTimed, let hold = item.exercise.holdSeconds {
                Button {
                    session.startHold(for: item)
                } label: {
                    Label("Hold timer (\(Format.clock(hold)))", systemImage: "timer")
                        .font(.subheadline)
                }
                .buttonStyle(.bordered)
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
    }
}

// MARK: - Shared timer bar (rest or hold)

private struct TimerBar: View {
    let timer: CountdownTimer

    var body: some View {
        VStack(spacing: 8) {
            HStack {
                Image(systemName: "timer")
                Text(timer.label)
                    .font(.subheadline.bold())
                Spacer()
                Text(Format.clock(timer.remaining))
                    .font(.system(.title2, design: .rounded).monospacedDigit())
                    .fontWeight(.bold)
                    .contentTransition(.numericText())
            }
            ProgressView(value: timer.progress)
                .tint(.accentColor)
            HStack(spacing: 10) {
                Button { timer.add(-15) } label: {
                    Label("15s", systemImage: "minus").frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)
                Button { timer.add(15) } label: {
                    Label("15s", systemImage: "plus").frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)
                Button(role: .cancel) { timer.stop() } label: {
                    Text("Skip").frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
            }
            .font(.subheadline)
        }
        .padding()
        .background(.regularMaterial)
    }
}
