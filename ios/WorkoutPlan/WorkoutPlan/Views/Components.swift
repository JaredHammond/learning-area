import SwiftUI

/// Prominent banner for the "pain is the throttle" rule.
struct GoldenRuleBanner: View {
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: "exclamationmark.triangle.fill")
                .foregroundStyle(.orange)
                .font(.title3)
            VStack(alignment: .leading, spacing: 4) {
                Text("Pain is the throttle")
                    .font(.subheadline.bold())
                Text(PlanLibrary.goldenRule)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.orange.opacity(0.12))
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
    }
}

/// A large monospaced time readout used by the timer screens.
struct TimeDisplay: View {
    let seconds: Int
    var size: CGFloat = 68

    var body: some View {
        Text(Format.clock(seconds))
            .font(.system(size: size, weight: .bold, design: .rounded).monospacedDigit())
            .contentTransition(.numericText())
    }
}

/// A small labelled statistic.
struct StatPill: View {
    let value: String
    let label: String
    var tint: Color = .accentColor

    var body: some View {
        VStack(spacing: 2) {
            Text(value)
                .font(.title2.bold().monospacedDigit())
                .foregroundStyle(tint)
            Text(label)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
    }
}

/// A full-width prominent button used to start sessions.
struct StartButton: View {
    let title: String
    var systemImage: String = "play.fill"
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Label(title, systemImage: systemImage)
                .font(.headline)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 6)
        }
        .buttonStyle(.borderedProminent)
    }
}
