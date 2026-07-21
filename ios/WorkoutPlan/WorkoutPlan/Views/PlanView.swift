import SwiftUI

/// The "This Week" tab: where you are in the program, the golden rule, the
/// walking progression, and the sample week.
struct PlanView: View {
    @Environment(WorkoutStore.self) private var store
    @State private var showMobility = false

    var body: some View {
        @Bindable var store = store
        NavigationStack {
            List {
                // Week + phase
                Section {
                    WeekStepper(week: $store.currentWeek)
                    PhaseSummary(phase: store.currentPhase)
                }

                // Golden rule
                Section {
                    GoldenRuleBanner()
                        .listRowInsets(EdgeInsets())
                        .listRowBackground(Color.clear)
                }

                // This week's progress
                Section("This Week") {
                    HStack {
                        StatPill(value: "\(store.walkCountThisWeek)", label: "Walks")
                        Divider()
                        StatPill(value: "\(store.walkMinutesThisWeek)", label: "Walk min")
                        Divider()
                        StatPill(value: "\(store.strengthCountThisWeek)", label: "Strength")
                    }
                    Button {
                        showMobility = true
                    } label: {
                        Label("Mobility routine (5 min)", systemImage: "figure.cooldown")
                    }
                }

                // Walking progression
                Section("Walking Progression") {
                    ForEach(PlanLibrary.walkPhases) { phase in
                        ProgressionRow(phase: phase, isCurrent: phase.contains(week: store.currentWeek))
                    }
                }

                // Sample week
                Section("Sample Week (~week 3+)") {
                    ForEach(PlanLibrary.sampleWeek) { day in
                        HStack(alignment: .top, spacing: 12) {
                            Text(day.day)
                                .font(.subheadline.bold())
                                .frame(width: 38, alignment: .leading)
                            Text(day.plan)
                                .font(.subheadline)
                        }
                    }
                }

                // Constraints
                Section("What this plan respects") {
                    ForEach(PlanLibrary.constraints, id: \.self) { line in
                        Label(line, systemImage: "checkmark.shield")
                            .font(.footnote)
                            .labelStyle(.titleAndIcon)
                    }
                }

                // Goal note
                Section {
                    Text(PlanLibrary.goalNote)
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle(PlanLibrary.programName)
            .sheet(isPresented: $showMobility) {
                MobilityView()
            }
        }
    }
}

private struct WeekStepper: View {
    @Binding var week: Int

    var body: some View {
        Stepper(value: $week, in: 1...24) {
            VStack(alignment: .leading, spacing: 2) {
                Text("Week \(week)")
                    .font(.title3.bold())
                Text(week <= PlanLibrary.totalProgramWeeks
                     ? "of \(PlanLibrary.totalProgramWeeks) structured weeks"
                     : "run-walk phase")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
    }
}

private struct PhaseSummary: View {
    let phase: WalkPhase

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(phase.title)
                    .font(.headline)
                Spacer()
                Label("\(phase.targetMinutes) min", systemImage: "target")
                    .font(.subheadline)
                    .foregroundStyle(.tint)
            }
            Text(phase.prescription)
                .font(.subheadline)
            Text(phase.notes)
                .font(.footnote)
                .foregroundStyle(.secondary)
        }
        .padding(.vertical, 2)
    }
}

private struct ProgressionRow: View {
    let phase: WalkPhase
    let isCurrent: Bool

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: isCurrent ? "circle.inset.filled" : "circle")
                .foregroundStyle(isCurrent ? Color.accentColor : Color.secondary)
                .padding(.top, 2)
            VStack(alignment: .leading, spacing: 2) {
                HStack {
                    Text(phase.weekLabel)
                        .font(.subheadline.bold())
                    Text("· \(phase.title)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                Text(phase.prescription)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
            Spacer()
        }
        .padding(.vertical, 2)
    }
}

#Preview {
    PlanView()
        .environment(WorkoutStore())
}
