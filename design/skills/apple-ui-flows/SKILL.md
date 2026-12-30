---
name: apple-ui-flows
description: "Design Apple app onboarding, forms, permission prompts, sheets, alerts, loading, validation, empty states, destructive actions, undo and recovery. Use for interaction logic and UI copy from entry through success or failure."
---

# Specify the full interaction

Start at the action that expresses intent. Identify the object, owner of the data, what will persist, where commitment happens and what can be reversed. For existing code, trace the real request, state storage and failure paths before promising recovery. Match the requested design or implementation medium.

## Choose the smallest interruption that works

- Resume prior work where safe. Keep startup lightweight. Teach a feature in context with an actual task. Make optional instruction skippable and revisitable.
- Use inline controls for local changes. Keep a label visible after typing. Choose the input method for the data, offer paste and autofill where appropriate, and validate when the person has provided enough information. Describe the fix next to the field. Preserve valid entries.
- Use a menu for ordinary commands, an action sheet on supported platforms for consequential choices arising from an intentional action, or an anchored popover for short contextual options when space permits. Plan how it adapts at compact width.
- For a bounded edit, title a sheet by task. Define Save, Cancel, interactive dismissal and background interruption. Ask about unsaved work only if it can be lost. Use a nonmodal inspector when editing should coexist with selection. Avoid stacked task sheets.
- Prefer recoverable changes and Undo for routine removal. Reserve alerts for urgent, actionable risks such as unexpected irreversible loss. Name the object and consequence. Make the safe exit clear and use the destructive role where appropriate. Check keyboard defaults and accidental activation.

[EditPlace.swift](examples/EditPlace.swift) puts these rules in one sheet: validation on Save, focus on the field to fix, one request at a time, a failure that keeps the entries, and a discard question only when something would be lost. See its [error state](examples/edit.png).

## Model the states

Write only applicable transitions. For each, name the next focus target and what survives dismissal or relaunch.

| State | Show and enable | Exit or recovery |
| --- | --- | --- |
| First use | Purpose, one next step, sample content clearly identified if needed | Let people skip optional setup |
| No matches | Active query and filters | Clear filters or edit the query without losing context |
| Waiting | Existing usable content, progress near the initiator, Cancel when safe | Prevent duplicate commits. Show determinate progress when measurable. Avoid fabricated percentages. |
| Invalid | Specific reason, example of an accepted value | Return focus to the problem, retain other fields |
| Denied or offline | What remains possible and which information is stale | Manual alternative, retry or relevant Settings route |
| Outcome uncertain | Explain that the result could not be confirmed | Check authoritative state before repeating a purchase, upload or send |
| Complete | Changed object, concise confirmation if useful, accessible status | Restore meaningful focus, retain access to Undo where supported |

## Protect consent

Ask for the smallest access at the point of need. Prefer a system picker for a single item when it avoids broad access. Write a concrete purpose sentence. If an explanation screen is genuinely necessary immediately before the system prompt, use one neutral “Continue” button that opens it. Avoid simulated permission buttons, steering arrows or repeated requests after denial. Offer another way to accomplish the goal where feasible.

For example, a trail journal can offer “Use Current Location” beside “Enter Place”. The system purpose string could read “Your location adds a starting point to this walk.” After denial, retain the title and let the person enter a place. An upload failure after saving locally can say “Saved on this iPhone. Upload paused.” Offer “Retry Upload” only if the local save and safe retry are real.

## Exercise the flow

Show the state transitions, final button labels and exact error copy with the change. Try back, swipe dismissal, keyboard submit, double activation, a delayed response after cancel, denial, loss of connectivity and relaunch. Check whether assistive focus reaches the correction and the resulting object. Mark untested outcomes. Verify the desired success path still works after each recovery.

See [inclusive alternatives](https://developer.apple.com/videos/play/wwdc2025/316/?time=535) and [the relationship between source and presentation](https://developer.apple.com/videos/play/wwdc2025/356/?time=420).

## Apple guidance

[launching](https://developer.apple.com/design/human-interface-guidelines/launching) · [onboarding](https://developer.apple.com/design/human-interface-guidelines/onboarding) · [privacy](https://developer.apple.com/design/human-interface-guidelines/privacy) · [entering data](https://developer.apple.com/design/human-interface-guidelines/entering-data) · [modality](https://developer.apple.com/design/human-interface-guidelines/modality) · [sheets](https://developer.apple.com/design/human-interface-guidelines/sheets) · [popovers](https://developer.apple.com/design/human-interface-guidelines/popovers) · [alerts](https://developer.apple.com/design/human-interface-guidelines/alerts) · [action sheets](https://developer.apple.com/design/human-interface-guidelines/action-sheets) · [feedback](https://developer.apple.com/design/human-interface-guidelines/feedback) · [progress indicators](https://developer.apple.com/design/human-interface-guidelines/progress-indicators) · [undo and redo](https://developer.apple.com/design/human-interface-guidelines/undo-and-redo) · [writing](https://developer.apple.com/design/human-interface-guidelines/writing)
