import SwiftUI

/// The "Plan" tab: shows the program and its days.
struct PlanView: View {
    @Environment(WorkoutStore.self) private var store

    var body: some View {
        NavigationStack {
            List {
                if let summary = store.plan.summary {
                    Section {
                        Text(summary)
                            .font(.callout)
                            .foregroundStyle(.secondary)
                    }
                }

                Section("Workout Days") {
                    ForEach(store.plan.days) { day in
                        NavigationLink {
                            DayDetailView(day: day)
                        } label: {
                            DayRow(day: day, lastDone: store.lastSession(dayTitle: day.title)?.date)
                        }
                    }
                }
            }
            .navigationTitle(store.plan.name)
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

private struct DayRow: View {
    let day: WorkoutDay
    let lastDone: Date?

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(day.title)
                .font(.headline)
            HStack(spacing: 8) {
                Label("\(day.exercises.count) exercises", systemImage: "list.bullet")
                Text("·")
                Text("\(day.totalSets) sets")
            }
            .font(.caption)
            .foregroundStyle(.secondary)

            if let lastDone {
                Text("Last done \(Format.dayFormatter.string(from: lastDone))")
                    .font(.caption2)
                    .foregroundStyle(.tertiary)
            }
        }
        .padding(.vertical, 2)
    }
}

#Preview {
    PlanView()
        .environment(WorkoutStore())
}
