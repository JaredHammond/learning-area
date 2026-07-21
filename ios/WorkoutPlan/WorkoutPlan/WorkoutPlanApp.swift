import SwiftUI

@main
struct WorkoutPlanApp: App {
    @State private var store = WorkoutStore()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(store)
        }
    }
}
