import SwiftUI

/// The "History" tab: weekly consistency stats plus every logged session.
struct HistoryView: View {
    @Environment(WorkoutStore.self) private var store

    var body: some View {
        NavigationStack {
            Group {
                if store.history.isEmpty {
                    ContentUnavailableView(
                        "No Sessions Yet",
                        systemImage: "clock.arrow.circlepath",
                        description: Text("Finish a walk, strength session, or mobility routine and it'll show up here.")
                    )
                } else {
                    List {
                        Section("This Week") {
                            HStack {
                                StatPill(value: "\(store.activeDaysThisWeek)", label: "Active days")
                                Divider()
                                StatPill(value: "\(store.walkMinutesThisWeek)", label: "Walk min")
                                Divider()
                                StatPill(value: "\(store.strengthCountThisWeek)", label: "Strength")
                            }
                        }

                        Section("All Sessions") {
                            ForEach(store.history) { session in
                                HistoryRow(session: session)
                            }
                            .onDelete { store.delete(at: $0) }
                        }
                    }
                }
            }
            .navigationTitle("History")
        }
    }
}

private struct HistoryRow: View {
    let session: LoggedSession

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: session.kind.symbol)
                .font(.title3)
                .foregroundStyle(.tint)
                .frame(width: 32)

            VStack(alignment: .leading, spacing: 2) {
                Text(session.title)
                    .font(.headline)
                if let detail = session.detail {
                    Text(detail)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                Text(Format.dayTimeFormatter.string(from: session.date))
                    .font(.caption2)
                    .foregroundStyle(.tertiary)
            }

            Spacer()

            Text(Format.minutes(session.durationSeconds))
                .font(.subheadline.monospacedDigit())
                .foregroundStyle(.secondary)
        }
        .padding(.vertical, 2)
    }
}

#Preview {
    HistoryView()
        .environment(WorkoutStore())
}
