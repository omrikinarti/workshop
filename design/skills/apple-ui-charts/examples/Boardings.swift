import Charts
import SwiftUI

/// Zero, missing and measured days stay three different things, on screen and in VoiceOver.
struct Boardings: View {
    struct Day: Identifiable {
        let id: String
        let count: Int?
    }

    let days = [
        Day(id: "Monday", count: 0), Day(id: "Tuesday", count: 12),
        Day(id: "Wednesday", count: nil), Day(id: "Thursday", count: 18),
    ]

    private var summary: String {
        let reported = days.compactMap(\.count)
        return "\(reported.reduce(0, +)) boardings across \(reported.count) reported days"
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("Daily boardings").font(.headline)
            Text(summary).foregroundStyle(.secondary)
            Chart(days) { day in
                BarMark(x: .value("Day", day.id), y: .value("Boardings", day.count ?? 0), width: .ratio(0.5))
                    .annotation(position: .top) {
                        Text(day.count.map(String.init) ?? "No report").font(.footnote).foregroundStyle(day.count == nil ? .secondary : .primary)
                    }
                    .accessibilityLabel(day.id)
                    .accessibilityValue(day.count.map { "\($0) boardings" } ?? "No report")
            }
            .chartYScale(domain: 0...20)
            // Every bar has its value, so a second scale would repeat it.
            .chartYAxis(.hidden)
            .chartXAxis { AxisMarks { AxisValueLabel() } }
            .frame(height: 220)
            .padding(.top, 12)
        }
        .padding()
    }
}
