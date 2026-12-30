import SwiftUI
import WidgetKit

/// Put this in a widget extension. Add `@main` to `NextTrainWidget` if it is the only widget there.
struct NextTrainEntry: TimelineEntry {
    let date: Date
    let stop: String
    let route: String
    let departure: Date
    /// False when the time comes from the timetable instead of a live report.
    let isLive: Bool
}

struct NextTrainProvider: TimelineProvider {
    private let sample = NextTrainEntry(date: .now, stop: "Oak Street", route: "Route 6", departure: .now.addingTimeInterval(480), isLive: true)

    func placeholder(in context: Context) -> NextTrainEntry { sample }
    func getSnapshot(in context: Context, completion: @escaping @Sendable (NextTrainEntry) -> Void) { completion(sample) }

    func getTimeline(in context: Context, completion: @escaping @Sendable (Timeline<NextTrainEntry>) -> Void) {
        // Replace the sample with stored data. The second entry stops calling the time live after five minutes.
        let stale = NextTrainEntry(date: sample.date.addingTimeInterval(300), stop: sample.stop, route: sample.route, departure: sample.departure, isLive: false)
        completion(Timeline(entries: [sample, stale], policy: .after(sample.departure)))
    }
}

struct NextTrainView: View {
    let entry: NextTrainEntry

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(entry.stop).font(.headline)
            Text(entry.route).font(.subheadline).foregroundStyle(.secondary)
            Spacer(minLength: 4)
            Text(entry.departure, style: .time).font(.title.weight(.semibold)).monospacedDigit().minimumScaleFactor(0.7)
            Text(entry.isLive ? "Live" : "Scheduled").font(.subheadline).foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
        .privacySensitive()
        .accessibilityElement(children: .combine)
    }
}

struct NextTrainWidget: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: "NextTrain", provider: NextTrainProvider()) { entry in
            NextTrainView(entry: entry)
                .containerBackground(.background, for: .widget)
                .widgetURL(URL(string: "transit://stop/oak-street"))
        }
        .configurationDisplayName("Next Train")
        .description("Shows the next departure from a saved stop.")
        .supportedFamilies([.systemSmall])
    }
}
