# Worked review · Rivermark

A tabletop exercise using all eight skills on a fictional transit app. The input, data and proposed screens are invented. Only the stated color measurements were executed against a tool. The exercise illustrates what an agent should deliver and where it should withhold a verdict.

## Input

> Riders want to know whether they can catch the next train. On iPhone we start with a full-screen map and ask for location at launch. The tabs are Home, Add, Saved and History. Favorite stops have pale gray text on glass tiles. Tapping Add opens a sheet over another sheet. On iPad, shrinking the window returns to Home. The design includes a permanent countdown activity, a line chart of delays, and a train SF Symbol for the app icon.

## First pass

**Highest risk.** Location denial blocks a task that can work from a stop name. Open Saved immediately when stops exist. Offer “Find a Stop” and “Use Current Location” as separate routes. Request access only on the second route. Example purpose text — “Your location helps find nearby stations.” Preserve the search when access is denied.

**Choice of structure.** The map makes sense for discovery. The repeat trip needs a comparable timetable. Give Saved and Explore stable destinations, put the map in Explore and expose arrival history in stop detail. Move Add into Saved as “Add Stop”. In this scenario the use of History is infrequent, an assumption to verify with riders.

**Draft iPhone content order**

```text
Saved                                Add Stop

Oak Street
Route 6 toward Central                   8 min
Platform 2                            Live

Next departure                           8:42
Arrival History

Saved                                 Explore
```

Make the stop identity and timetable readable without opening a detail screen. Keep the direction and time together in the spoken summary. Use a single Add Stop presentation with inline results, select the stop and return focus to the new row. Offer Undo after removal if the storage layer supports recovery.

## Stress the draft

| Probe | Failure in this design | Second pass and acceptance check |
| --- | --- | --- |
| Long direction at the largest text size | The right-aligned countdown competes with the destination | Stack time, route and platform. A rider can read all three without horizontal scrolling. |
| Telemetry stops | “8 min” quietly becomes false | Replace with “Scheduled 8:42” and “Live updates unavailable”. Do not show a live badge or keep decrementing the stale estimate. |
| Two iPad panes become one | The current station and filter can disappear | Retain station ID, filter and scroll anchor per window. Keep detail in front. Back opens the filtered list. Widening restores the highlighted stop. |
| Locked phone | A specific travel destination may reveal private information | Offer redaction and a general status. Deep link only after checking access. Remove obsolete state when the trip ends. |
| Busy map behind text | A text-token measurement cannot establish contrast | Put timetable rows on a stable semantic surface. Keep the map in Explore. Check navigation controls on light, dark and detailed map regions. |

### Contrast experiment

For a proposed **opaque** white timetable surface and 17 pt regular text, I ran the included calculator with a 4.5:1 target. The original translucent tile remains unmeasured.

| Candidate | Computed ratio | Decision |
| --- | --- | --- |
| `#777777` | 4.478089:1 | Fail, even though rounding to one decimal suggests otherwise |
| `#767676` | 4.542225:1 | Pass for this pair, little margin |
| `#595959` | 7.004729:1 | Pass for this pair, useful light-appearance fallback |

Prefer a semantic text color in the actual app. Recheck the resolved color in dark and increased contrast appearances. This experiment makes no claim about the rendered native UI.

## Extend without copying the screen

**Chart.** Recorded delays in minutes for the last four departures were 0, 12, unavailable and 18. Use discrete bars with a zero baseline, an explicit missing slot and selectable time labels. The third reads “8:12, no report” in this fixture. Reject “Delays rose steadily” because the gap prevents that conclusion. Show the underlying records.

**System surfaces.** Use a widget for recurring access to the saved stop. Offer an optional Live Activity for a specific tracked trip. Separate trip ID from phase and updated ETA. Compact shows “6” and “8 min”, expanded adds the platform. End immediately at arrival or cancellation. A platform change can merit a notification when authorized. Avoid duplicating routine countdown updates.

**App identity.** Replace the proposed system symbol with an original bend in a river forming a track. Use a navy background and two separated foreground paths. Verify the negative space in monochrome and circular crops. Reserve a permitted system symbol for navigation inside the app.

## What would count as done

Run the same trip from fresh launch and a stale widget link, deny location, then edit a saved stop and resize the iPad window. Repeat with VoiceOver and very large text. Verify that informational labels and the separate “Add Stop” action are reachable, then interrupt the network during tracking. Check focus, state restoration, timestamps, redaction and final dismissal on supported devices. All of these runtime checks remain open in this fictional case.
