import SwiftUI

/// The "History" tab: every saved workout, most recent first.
struct HistoryView: View {
    @Environment(WorkoutStore.self) private var store

    var body: some View {
        NavigationStack {
            Group {
                if store.history.isEmpty {
                    ContentUnavailableView(
                        "No Workouts Yet",
                        systemImage: "clock.arrow.circlepath",
                        description: Text("Finish a workout from the Plan tab and it'll show up here.")
                    )
                } else {
                    List {
                        Section {
                            HStack {
                                Stat(value: "\(store.totalWorkouts)", label: "Total")
                                Divider()
                                Stat(value: "\(store.thisWeekCount)", label: "This week")
                            }
                            .frame(maxWidth: .infinity)
                        }

                        Section("History") {
                            ForEach(store.history) { session in
                                NavigationLink {
                                    HistoryDetailView(session: session)
                                } label: {
                                    HistoryRow(session: session)
                                }
                            }
                            .onDelete { offsets in
                                store.delete(at: offsets)
                            }
                        }
                    }
                }
            }
            .navigationTitle("History")
        }
    }
}

private struct Stat: View {
    let value: String
    let label: String
    var body: some View {
        VStack(spacing: 2) {
            Text(value)
                .font(.title2.bold().monospacedDigit())
            Text(label)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
    }
}

private struct HistoryRow: View {
    let session: WorkoutSession

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text(session.dayTitle)
                    .font(.headline)
                Spacer()
                Text(Format.dayFormatter.string(from: session.date))
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            HStack(spacing: 12) {
                Label("\(session.totalCompletedSets) sets", systemImage: "checkmark.circle")
                if session.totalVolume > 0 {
                    Label(Format.weight(session.totalVolume), systemImage: "scalemass")
                }
                if let duration = Format.duration(session.durationSeconds) {
                    Label(duration, systemImage: "timer")
                }
            }
            .font(.caption)
            .foregroundStyle(.secondary)
        }
        .padding(.vertical, 2)
    }
}

#Preview {
    HistoryView()
        .environment(WorkoutStore())
}
