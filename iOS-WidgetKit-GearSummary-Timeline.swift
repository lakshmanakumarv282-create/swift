import SwiftUI
import WidgetKit

struct GearSummaryEntry: TimelineEntry {
    let date: Date
    let availableCount: Int
    let maintenanceCount: Int
}

struct GearSummaryProvider: TimelineProvider {
    func placeholder(in context: Context) -> GearSummaryEntry {
        GearSummaryEntry(date: .now, availableCount: 8, maintenanceCount: 2)
    }

    func getSnapshot(in context: Context, completion: @escaping (GearSummaryEntry) -> Void) {
        completion(GearSummaryEntry(date: .now, availableCount: 8, maintenanceCount: 2))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<GearSummaryEntry>) -> Void) {
        let entry = GearSummaryEntry(date: .now, availableCount: 8, maintenanceCount: 2)
        let nextUpdate = Calendar.current.date(byAdding: .hour, value: 1, to: .now) ?? .now.addingTimeInterval(3600)
        completion(Timeline(entries: [entry], policy: .after(nextUpdate)))
    }
}

struct GearSummaryWidgetView: View {
    let entry: GearSummaryEntry

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Label("Gear Inventory", systemImage: "camera")
                .font(.headline)
            Text("\(entry.availableCount) Available")
                .font(.title2.bold())
            Text("\(entry.maintenanceCount) Need Maintenance")
                .font(.caption)
        }
        .padding()
    }
}

struct GearSummaryWidget: Widget {
    let kind = "GearSummaryWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: GearSummaryProvider()) { entry in
            GearSummaryWidgetView(entry: entry)
        }
        .configurationDisplayName("Gear Summary")
        .description("View available gear and maintenance counts.")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}
