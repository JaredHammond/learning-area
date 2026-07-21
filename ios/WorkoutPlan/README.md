# Comeback — a native iOS app for the Beginner Comeback Plan

A small, self-contained SwiftUI app for a **walking-first, injury-aware**
training plan (IT band + tailbone constraints, triglyceride goal, gradual
return to running).

It gives you: a **free walk timer**, guided **interval walk** and **run-walk**
timers, a trackable **strength routine** with rest + plank-hold timers, a
guided **mobility routine**, week-by-week **progression**, and a **history**
focused on your weekly walking minutes. Everything is stored **locally on your
device** — no account, no network, no dependencies.

## Requirements

- A **Mac** with **Xcode 16 or newer** (the project uses Xcode 16's
  file-system-synchronized project format).
- iOS **17.0+** on the target iPhone.
- A free Apple ID is enough to run it on your own device (a paid Apple
  Developer account is only needed for the App Store / TestFlight).

## Run it on your iPhone

1. Open `WorkoutPlan.xcodeproj` in Xcode.
2. Select the **WorkoutPlan** target → **Signing & Capabilities** tab.
   - Set **Team** to your Apple ID (add it under Xcode ▸ Settings ▸ Accounts).
   - If the bundle ID is taken, change **Bundle Identifier** to something
     unique, e.g. `com.yourname.Comeback`.
3. Plug in your iPhone and pick it from the device menu at the top.
4. Press **Run** (⌘R). The first time, trust the developer profile on your
   phone: **Settings ▸ General ▸ VPN & Device Management**.

You can also pick an **iPhone Simulator** to try it without a device.

## The tabs

- **This Week** — which program week you're on (tap the stepper to advance),
  this week's walking target, the "pain is the throttle" rule, the full
  walking progression, and the sample week.
- **Walk** — three modes: *Free walk* (stopwatch vs. the week's target),
  *Interval* (5 × 2 min brisk / 2 min easy, weeks 5–6), and *Run-walk*
  (the run/walk ladder for week 8+).
- **Strength** — the glutes/hips + tailbone-safe core routine. Start a session
  to check off sets, auto-rest between them, and run a hold timer for planks.
- **History** — every logged session, plus weekly active-days and
  walk-minutes stats.

## Change the plan

Open **`WorkoutPlan/Models/PlanData.swift`** — that single file defines the
whole program: the golden rule, walking phases, strength groups, mobility
moves, sample week, and the run-walk ladder. Edit the values and re-run; the
rest of the app adapts.

## Project layout

```
WorkoutPlan/
  WorkoutPlanApp.swift        app entry point
  Models/
    Plan.swift                program types (strength, mobility, walking, run-walk)
    PlanData.swift            ← YOUR PLAN LIVES HERE
    History.swift             logged-session types
  Store/
    WorkoutStore.swift        current week + history persistence + weekly stats
    StrengthSession.swift     live strength state (sets, rest/hold timer)
  Support/
    IntervalEngine.swift      guided interval timer (walk intervals, run-walk, mobility)
    Stopwatch.swift           count-up timer for free walks
    CountdownTimer.swift      rest / plank-hold timer
    Haptics.swift             haptic + sound feedback
    Formatting.swift          time formatting
  Views/
    RootView.swift            tab bar
    PlanView.swift            "This Week" tab
    WalkView.swift            walk mode picker
    WalkTimerView.swift       free-walk stopwatch
    IntervalSessionView.swift guided interval screen
    MobilityView.swift        mobility routine launcher
    StrengthView.swift        strength routine overview
    StrengthSessionView.swift strength tracking
    HistoryView.swift         session history
    Components.swift          shared UI pieces
```

## A note on the app icon

The `AppIcon` slot is intentionally left blank so the project builds cleanly.
Drop a 1024×1024 PNG into `Assets.xcassets/AppIcon.appiconset` in Xcode
whenever you want a real icon.
