import SwiftUI

struct RootView: View {
    var body: some View {
        TabView {
            PlanView()
                .tabItem { Label("This Week", systemImage: "calendar") }

            WalkView()
                .tabItem { Label("Walk", systemImage: "figure.walk") }

            StrengthView()
                .tabItem { Label("Strength", systemImage: "figure.strengthtraining.functional") }

            HistoryView()
                .tabItem { Label("History", systemImage: "clock.arrow.circlepath") }
        }
    }
}

#Preview {
    RootView()
        .environment(WorkoutStore())
}
