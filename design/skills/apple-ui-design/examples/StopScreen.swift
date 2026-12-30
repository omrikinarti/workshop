import SwiftUI

/// The question is "Can I catch it?". Everything above the answer is in the way.
struct StopScreenBefore: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                RoundedRectangle(cornerRadius: 20).fill(.green.opacity(0.25)).frame(height: 300)
                    .overlay { Image(systemName: "map").font(.largeTitle) }
                Text("YOUR STOP").font(.caption).foregroundStyle(.secondary)
                Text("Never miss a ride again").font(.title2.bold())
                HStack {
                    ForEach(["3 routes", "12 trips", "98% on time"], id: \.self) { value in
                        Text(value).font(.caption).padding(12)
                            .background(.blue.opacity(0.15), in: .rect(cornerRadius: 12))
                    }
                }
                Text("Oak Street · Route 6 · Central · 8 min").font(.footnote).foregroundStyle(.secondary)
                Button("Submit") {}.buttonStyle(.borderedProminent)
                Button("View more") {}.buttonStyle(.borderedProminent)
            }
            .padding()
        }
    }
}

struct StopScreenAfter: View {
    struct Departure: Identifiable {
        let id: Int
        let route: String
        let direction: String
        let time: String
        let source: String
    }

    let departures = [
        Departure(id: 1, route: "Route 6", direction: "Toward Central", time: "8 min", source: "Live"),
        Departure(id: 2, route: "Route 6", direction: "Toward Central", time: "8:42", source: "Scheduled"),
        Departure(id: 3, route: "Route 12", direction: "Toward Harbor", time: "8:47", source: "Scheduled"),
    ]

    var body: some View {
        NavigationStack {
            List(departures) { departure in
                LabeledContent {
                    VStack(alignment: .trailing) {
                        Text(departure.time).font(.title3.weight(.semibold)).monospacedDigit().foregroundStyle(.primary)
                        Text(departure.source).font(.subheadline)
                    }
                } label: {
                    Text(departure.route).font(.headline)
                    Text(departure.direction)
                }
                .accessibilityElement(children: .combine)
            }
            .navigationTitle("Oak Street")
            .toolbar { Button("Map", systemImage: "map") {} }
        }
    }
}
