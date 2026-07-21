import SwiftUI

/// The "Walk" tab: free walk (stopwatch), brisk/easy interval walk, and the
/// run-walk return.
struct WalkView: View {
    @Environment(WorkoutStore.self) private var store

    enum Mode: String, CaseIterable, Identifiable {
        case free = "Free walk"
        case interval = "Interval"
        case runWalk = "Run-walk"
        var id: String { rawValue }
    }

    private enum Launch: Int, Identifiable {
        case free, interval, runWalk
        var id: Int { rawValue }
    }

    @State private var mode: Mode = .free
    @State private var runWalkLevel = PlanLibrary.runWalkLevels[0]
    @State private var launch: Launch?

    var body: some View {
        NavigationStack {
            List {
                Section {
                    Picker("Mode", selection: $mode) {
                        ForEach(Mode.allCases) { Text($0.rawValue).tag($0) }
                    }
                    .pickerStyle(.segmented)
                    .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
                }

                switch mode {
                case .free:     freeSection
                case .interval: intervalSection
                case .runWalk:  runWalkSection
                }
            }
            .navigationTitle("Walk")
            .fullScreenCover(item: $launch) { which in
                switch which {
                case .free:
                    WalkTimerView(targetMinutes: store.currentPhase.targetMinutes)
                case .interval:
                    IntervalSessionView(
                        title: "Interval Walk",
                        subtitle: "5 × (2 min brisk / 2 min easy)",
                        kind: .intervalWalk,
                        phases: PlanLibrary.intervalWalkPhases()
                    )
                case .runWalk:
                    IntervalSessionView(
                        title: "Run-Walk",
                        subtitle: runWalkLevel.label,
                        kind: .runWalk,
                        phases: PlanLibrary.runWalkPhases(level: runWalkLevel)
                    )
                }
            }
        }
    }

    // MARK: - Sections

    private var freeSection: some View {
        Section {
            VStack(alignment: .leading, spacing: 8) {
                Text("This week's target")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Text("\(store.currentPhase.targetMinutes) min · \(store.currentPhase.title)")
                    .font(.title3.bold())
                Text(store.currentPhase.prescription)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            .padding(.vertical, 4)

            StartButton(title: "Start Walk") { launch = .free }
                .listRowInsets(EdgeInsets(top: 4, leading: 16, bottom: 8, trailing: 16))
        } footer: {
            Text("A plain timed walk. Aim for a pace where you can talk but not sing.")
        }
    }

    private var intervalSection: some View {
        Section {
            VStack(alignment: .leading, spacing: 6) {
                Text("Weeks 5–6 · Brisk")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Text("5 × (2 min brisk / 2 min easy)")
                    .font(.title3.bold())
                Text("With a 5-min easy warm-up and cool-down. This is where triglycerides move.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            .padding(.vertical, 4)

            StartButton(title: "Start Interval Walk", systemImage: "figure.walk.motion") {
                launch = .interval
            }
            .listRowInsets(EdgeInsets(top: 4, leading: 16, bottom: 8, trailing: 16))
        } footer: {
            Text("Gentle inclines are fine — avoid steep downhills (worst for the IT band).")
        }
    }

    private var runWalkSection: some View {
        Group {
            Section {
                Picker("Level", selection: $runWalkLevel) {
                    ForEach(PlanLibrary.runWalkLevels) { level in
                        Text(level.label).tag(level)
                    }
                }
                .pickerStyle(.inline)
            } header: {
                Text("Level (week 8+, pain-free only)")
            }

            Section {
                StartButton(title: "Start Run-Walk", systemImage: "figure.run") {
                    launch = .runWalk
                }
                .listRowInsets(EdgeInsets(top: 4, leading: 16, bottom: 8, trailing: 16))
            } footer: {
                VStack(alignment: .leading, spacing: 6) {
                    ForEach(PlanLibrary.runWalkRules, id: \.self) { rule in
                        Label(rule, systemImage: "info.circle")
                            .labelStyle(.titleAndIcon)
                    }
                }
                .font(.footnote)
            }
        }
    }
}

#Preview {
    WalkView()
        .environment(WorkoutStore())
}
