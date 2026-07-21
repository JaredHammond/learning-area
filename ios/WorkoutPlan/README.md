# WorkoutPlan — a native iOS workout tracker

A small, self-contained SwiftUI app for following a training program on your
iPhone: view your plan, log sets and reps, run a rest timer between sets, and
keep a history of past workouts.

Everything is stored **locally on your device** (a JSON file in the app's
Documents folder). No account, no network, no third-party dependencies.

## Requirements

- A **Mac** with **Xcode 16 or newer** (the project uses Xcode 16's
  file-system-synchronized project format).
- iOS **17.0+** on the target iPhone.
- A free Apple ID is enough to run it on your own device (a paid Apple
  Developer account is only needed for the App Store / TestFlight).

## Run it on your iPhone

1. Open `WorkoutPlan.xcodeproj` in Xcode.
2. Select the **WorkoutPlan** target → **Signing & Capabilities** tab.
   - Set **Team** to your Apple ID (add it under Xcode ▸ Settings ▸ Accounts
     if it isn't there).
   - If Xcode complains the bundle ID is taken, change **Bundle Identifier**
     to something unique, e.g. `com.yourname.WorkoutPlan`.
3. Plug in your iPhone (or use the same Wi-Fi network) and pick it from the
   device menu at the top.
4. Press **Run** (⌘R). The first time, you may need to trust the developer
   profile on your phone: **Settings ▸ General ▸ VPN & Device Management**.

You can also just pick an **iPhone Simulator** from the device menu to try it
without a physical device.

## Change the workout to your own plan

Open **`WorkoutPlan/Models/PlanData.swift`** — that single file defines the
whole program. Edit the days and exercises, then re-run. The rest of the app
(tracking, timer, history) adapts automatically. Each `Exercise` supports:

| field             | required | example                    |
|-------------------|----------|----------------------------|
| `name`            | yes      | `"Barbell Bench Press"`    |
| `sets`            | yes      | `4`                        |
| `reps`            | yes      | `"5"`, `"8-12"`, `"AMRAP"` |
| `notes`           | no       | `"Controlled descent"`     |
| `suggestedWeight` | no       | `"RPE 8"`, `"bodyweight"`  |
| `restSeconds`     | no       | `120` (default `90`)       |

## Project layout

```
WorkoutPlan/
  WorkoutPlanApp.swift       app entry point
  Models/
    Plan.swift               program types (Exercise, WorkoutDay, TrainingPlan)
    PlanData.swift           ← YOUR PLAN LIVES HERE
    History.swift            saved-workout types
  Store/
    WorkoutStore.swift       loads/saves history, exposes the plan
    ActiveWorkout.swift      live session state + rest timer
  Views/
    RootView.swift           tab bar
    PlanView.swift           list of days
    DayDetailView.swift      day preview + Start button
    WorkoutSessionView.swift set/rep logging (the main screen)
    RestTimerBar.swift       countdown between sets
    FinishSheet.swift        end-of-workout summary
    HistoryView.swift        past workouts
    HistoryDetailView.swift  one past workout
  Support/
    Haptics.swift            haptic + sound feedback
    Formatting.swift         time / weight formatting
```

## Features

- Tap through your plan day by day.
- Log reps and weight per set; check sets off as you go.
- Finishing a set auto-starts a rest timer (per-exercise length, with
  +/-15s and skip, plus a haptic + tone when it ends).
- Each new session pre-fills with last time's numbers so you can aim to beat
  them.
- History tab with per-workout detail and simple volume stats.
