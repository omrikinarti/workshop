---
name: apple-ui-glanceable
description: "Design widgets, watchOS complications, Live Activities, Dynamic Island presentations and notification content. Use for glanceable Apple system surfaces, update policies, privacy, quick actions and deep links."
---

# Design for a glance and a return

State what someone needs to know without opening the app. Identify who can see the device, the useful lifetime of the information, the data source and the object that should open on activation. Check OS support and system presentation rules before promising a surface or refresh rate.

## Choose the surface

| Need | Surface | Example |
| --- | --- | --- |
| A recurring lookup, updated periodically | Widget | Next train at a saved station |
| A tiny, frequently consulted wrist value | Watch complication | Departure time and route |
| Progress for a specific event with a start and end | Live Activity | A journey currently in progress |
| A timely change worth interrupting for | Notification with appropriate authorization | A platform change requiring action |

If the value only matters while using the app, show it inline. Avoid duplicate interruptions. The HIG favors short to medium Live Activities, typically up to eight hours. Check current technical limits separately. Keep ads and unrelated promotional content off the activity.

## Specify each presentation

- **Widget.** Define the smallest useful value and label. Add meaningful context at larger families. Use real text and supported system date or timer formatting. Include a realistic gallery preview and privacy-safe placeholder. Check tinted, monochrome, background-removed and distance viewing contexts where supported. Restrict quick actions to simple, predictable changes and design a visible failure state.
- **Complication.** Prioritize one timely fact per supported family. Use timeline entries for predictable changes. Give each complication its own relevant route and consider the wrist-down or Always On exposure.
- **Live Activity.** Sketch minimal, compact leading and trailing, expanded and Lock Screen presentations. Make the minimal mark recognizable among concurrent activities. Read both compact parts together. Keep critical content clear of the camera region. Add detail and an appropriate quick action when expanded. Check StandBy and paired Watch where relevant. Avoid drawing arrows toward the Dynamic Island.
- **Notification.** Write a concise update and a private preview fallback. Choose the least disruptive appropriate delivery. Avoid sending repeated alerts for the same event. Respect quiet settings. Never depend on an alert being delivered for the main task to work.

## Trace a lifecycle

Show **trigger → current data → stale or disconnected → changed → completed or canceled → removed**. Choose a truthful stale policy, meaningful change threshold, user opt-out and privacy fallback. Update for new information. Avoid claims of per-second network refresh. Deep link to the correct object, validating access and providing a safe route if the object no longer exists.

[NextTrainWidget.swift](examples/NextTrainWidget.swift) is a small widget whose second timeline entry changes “Live” to “Scheduled” when the data is stale. See the [layout](examples/small.png).

Example — Train 6 starts tracking when the rider chooses “Follow Trip”. Minimal shows the route badge, compact pairs “6” with “8 min”, expanded adds destination and platform. On loss of live data replace the countdown with “Scheduled 8:42” in a layout with room for that qualification. In the compact view use a neutral status if the qualification won't fit. At arrival end tracking immediately with a final state. Choose how long a summary remains useful on surfaces that retain it. Suppress sensitive itinerary details on a locked device.

Separate fixed attributes like trip identity from changing state like arrival estimate and phase. Define when the state goes stale. On Watch identify the moment that makes the widget especially relevant, such as the minutes before departure. See [Live Activity data modeling](https://developer.apple.com/videos/play/wwdc2026/223/?time=182) and [Smart Stack relevance](https://developer.apple.com/videos/play/wwdc2023/10309/?time=601).

Return a surface-by-state table, exact copy, data freshness assumptions and routes. Test no data, redaction, two simultaneous activities, larger type, an expired link and cancellation. Record observed results or untested assumptions. Use [official templates](https://developer.apple.com/design/resources/) and check [multiple sensory cues](https://developer.apple.com/videos/play/wwdc2025/316/?time=535).

## Apple guidance

[widgets](https://developer.apple.com/design/human-interface-guidelines/widgets) · [complications](https://developer.apple.com/design/human-interface-guidelines/complications) · [live activities](https://developer.apple.com/design/human-interface-guidelines/live-activities) · [notifications](https://developer.apple.com/design/human-interface-guidelines/notifications) · [managing notifications](https://developer.apple.com/design/human-interface-guidelines/managing-notifications) · [always on](https://developer.apple.com/design/human-interface-guidelines/always-on) · [privacy](https://developer.apple.com/design/human-interface-guidelines/privacy)
