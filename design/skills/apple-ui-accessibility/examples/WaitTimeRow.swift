import SwiftUI

/// Reads as one sentence, stacks at large sizes, and never relies on color.
struct WaitTimeRow: View {
    let place: String
    let minutes: Int
    let change: Int
    let showHistory: () -> Void
    @Environment(\.dynamicTypeSize) private var typeSize
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    private var trend: String {
        change == 0 ? "No change since noon" : "\(change > 0 ? "Up" : "Down") \(abs(change)) min since noon"
    }

    var body: some View {
        let layout = typeSize.isAccessibilitySize
            ? AnyLayout(VStackLayout(alignment: .leading, spacing: 8))
            : AnyLayout(HStackLayout(spacing: 16))
        layout {
            VStack(alignment: .leading, spacing: 2) {
                Text(place).font(.headline)
                // The words carry the meaning. The symbol only speeds up scanning.
                Label(trend, systemImage: change > 0 ? "arrow.up" : change < 0 ? "arrow.down" : "equal")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .accessibilityHidden(true)

            Text("\(minutes) min")
                .font(.title2.weight(.semibold))
                .monospacedDigit()
                .contentTransition(reduceMotion ? .identity : .numericText())
                .accessibilityLabel("\(place), wait time \(minutes) minutes, \(trend)")

            Button("View History", systemImage: "clock.arrow.circlepath", action: showHistory)
                .labelStyle(.iconOnly)
                .frame(minWidth: 44, minHeight: 44)
                .contentShape(.rect)
                .accessibilityLabel("View history for \(place)")
                .accessibilityInputLabels(["View History", "History"])
        }
        .buttonStyle(.borderless)
    }
}

struct WaitTimes: View {
    var body: some View {
        NavigationStack {
            List {
                WaitTimeRow(place: "Oak Street Clinic", minutes: 12, change: 3) {}
                WaitTimeRow(place: "Harbor Clinic", minutes: 25, change: -5) {}
                WaitTimeRow(place: "Mill Road Clinic", minutes: 8, change: 0) {}
            }
            .navigationTitle("Wait Times")
        }
    }
}
