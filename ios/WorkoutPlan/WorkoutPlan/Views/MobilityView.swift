import SwiftUI

/// Launches the guided mobility routine (after every walk, ~5 min).
struct MobilityView: View {
    var body: some View {
        IntervalSessionView(
            title: "Mobility",
            subtitle: "\(PlanLibrary.mobility.count) moves · post-walk",
            kind: .mobility,
            phases: PlanLibrary.mobilityPhases()
        )
    }
}

#Preview {
    MobilityView()
        .environment(WorkoutStore())
}
