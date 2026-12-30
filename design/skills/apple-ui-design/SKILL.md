---
name: apple-ui-design
description: "Design or critique an Apple app screen or end-to-end UI from a brief, screenshot, Figma export, or code. Use for broad Apple HIG reviews, layout, hierarchy, and redesign priorities. Use narrower skills for a single control, flow, or asset."
---

# Design from the task outward

Work toward a usable revision of the supplied interface. Match the requested medium. For an implementation request, change the project and exercise it where possible. For a critique, show the corrected arrangement and copy. Avoid a generic list of HIG tips.

## Establish the starting point

1. Inspect the current screens, actual content, project conventions, supported platforms and deployment floor. Identify the user's goal, the decision they need to make, and the consequence of a mistake. Use explicit assumptions for gaps that don't block the work.
2. Write one testable sentence. “A commuter can find the next departure for a saved stop, even with one hand and a poor connection.” Define success at the end of the task, including any recovery.
3. Inventory each visible element. Mark it as orientation, content, destination, action, status or decoration. Separate what the evidence shows from inferred behavior. A screenshot can show a clipped label. It cannot establish the size of a hit area.
4. For a specialist question, follow the relevant HIG page below or search the [HIG topic finder](references/topics.md) by component or technology. On the web, preserve semantics, browser history, zoom and keyboard behavior. Treat Apple conventions as design references and avoid requiring native frameworks.

## Cut before you style

Go through the inventory and delete. This step usually improves a screen more than any styling.

- **Check that navigation is needed at all.** If the content fits one scrolling page, show the page. A Mac window can often show in full what an iPhone splits into a list and details.
- **Say each fact once per screen.** Remove slogans, labels above titles, and subtitles that repeat the title.
- **Remove numbers nobody acts on**, such as counts, totals and percentages in tiles. Never invent one to fill a space.
- **Keep one dominant element and one filled button per screen.** Name the button after what it does.
- **Lay facts out in rows and columns.** Do not chain them with dots or slashes.
- **Group with space first**, then a single separator. Cards inside cards, badges on ordinary items and icons that repeat a label can all go.

If the project has its own rules on this, follow them.

![Before: a large map, a slogan, three number tiles, two filled buttons and one line that holds the answer](examples/before.png)
![After: the stop as the title and one row per departure](examples/after.png)

Both screens are in [StopScreen.swift](examples/StopScreen.swift).

## Make two passes

**Structure first.** Sketch the current path in words. Identify where a person would have to guess their location, next move or return route. Group content by the decision it supports. Compare two arrangements when the choice matters. Choose based on task frequency, cost of a wrong action and available width. For example, use a sortable list to compare departure times and a map when spatial relationships drive the choice. Give the other representation a clear entry point if it remains useful.

**Visual hierarchy second.** Create a reading order using realistic labels and values. Set the screen title, leading alignment, section boundaries and the emphasis of one primary decision per relevant region. Let related values sit closer together than unrelated groups. Reduce the view to thumbnail size or squint at it. Check whether the intended content and next action survive. Then enlarge the longest text, remove imagery and check again. Restore identity through content, voice or one distinctive interaction where it helps recognition.

## Challenge the revision

Use Apple's eight [design principles](https://developer.apple.com/design/human-interface-guidelines/design-principles) as questions. Use those that change a decision.

| Principle | A question to answer with evidence |
| --- | --- |
| Purpose | Which object or outcome earns the most prominent position? |
| Agency | Can someone decline, change course, undo or resume? |
| Responsibility | What data or consequence would surprise them? |
| Familiarity | Does the familiar control produce the expected result? |
| Flexibility | Does the task survive a change in input, window, language or text size? |
| Simplicity | What can move into detail without hiding a prerequisite or cost? |
| Craft | Do the baseline, loading transition and last scroll position still work? |
| Delight | Which moment adds recognition or pleasure on repeat use? Can motion be reduced? |

Walk the path with realistic data, zero results, first use, stale or offline data, a failure and the longest supported translation. Include the smallest supported width with large type. For risky changes, exercise cancellation and relaunch. Fix blockers and rerun the same path. Use available builds, previews, screenshots and accessibility tools. Record which are unavailable.

## Hand off a decision

Lead with the proposed screen or working change. Show each significant finding as **location → evidence → impact → change → retest**. Rank blocked tasks or data loss ahead of friction, then polish. For consequential recommendations link the exact source, identify platform scope, and label your own design judgment. Keep open questions and unverified behavior separate from observed results.

Example for a saved stop with a large decorative map and two unlabeled pins

- **Before** — The map occupies the first viewport. The stop name and timetable are below it. A returning rider has to scroll to answer “Can I catch it?”
- **After** — Title “Oak Street”. Each row has the route and direction on the leading side, and the time with “Live” or “Scheduled” on the trailing side. Put Map in the toolbar. When offline replace the live countdown with a scheduled time and the last update. Reflow route and time onto separate lines as needed.
- **Retest** — Open that stop from a saved link, enlarge type, disconnect, then reconnect. Verify the rider sees the direction and can distinguish scheduled from live times without color.

See the [structure exercise](https://developer.apple.com/videos/play/wwdc2025/359/?time=71), [content grouping](https://developer.apple.com/videos/play/wwdc2025/359/?time=499) and [visual stress test](https://developer.apple.com/videos/play/wwdc2025/359/?time=808). The commuter example and review procedure are original applications.

## Apple guidance

[layout](https://developer.apple.com/design/human-interface-guidelines/layout) · [lists and tables](https://developer.apple.com/design/human-interface-guidelines/lists-and-tables) · [collections](https://developer.apple.com/design/human-interface-guidelines/collections) · [writing](https://developer.apple.com/design/human-interface-guidelines/writing) · [feedback](https://developer.apple.com/design/human-interface-guidelines/feedback) · [inclusion](https://developer.apple.com/design/human-interface-guidelines/inclusion) · [accessibility](https://developer.apple.com/design/human-interface-guidelines/accessibility)
