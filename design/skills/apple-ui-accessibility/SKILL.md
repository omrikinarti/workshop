---
name: apple-ui-accessibility
description: "Audit or improve accessibility and localization in Apple app UIs. Use for VoiceOver, Dynamic Type, hit targets, contrast, Reduce Motion, keyboard, Switch Control, Voice Control, RTL, inclusive alternatives or Accessibility Nutrition Label preparation."
---

# Test an entire task

Inventory common tasks with meaningful start and end points. Include setup, sign-in, purchases, settings and error recovery when present. Record platform, OS, build, language, appearance, assistive settings and evidence source. Run with one adaptation at a time to isolate problems, then combine stressors. When editing, fix the highest-impact barrier and repeat the same path.

[WaitTimeRow.swift](examples/WaitTimeRow.swift) shows the pattern for a data row: one spoken summary, a separate action with its own name, a trend in words, a stacked layout at accessibility sizes, and no number animation under Reduce Motion. See it at the [default size](examples/default.png).

## Inspect and exercise

1. **Semantics.** Prefer native controls and headings. Walk the accessibility tree in both directions. Give a control a concise name, correct trait, current value or state and an optional hint for a nonobvious result. Keep the visible name speakable. Omit redundant role words. Group a single logical object, keeping independent actions reachable. Hide decorative images. Describe the purpose of meaningful ones.
2. **Navigation.** With VoiceOver, locate the task by heading, activate a control, trigger an error, repair it, dismiss the presentation and find the resulting object. Check modal containment, sensible focus return and announcements for meaningful asynchronous changes. Avoid repeated announcements of every progress tick. Test with the screen hidden where feasible.
3. **Input.** Inspect the actual activation region and adjacent targets. Exercise without swipes, long presses, drag, hover or precision gestures using visible controls. Check Full Keyboard Access, Switch Control scanning and Voice Control by visible name where available. Verify focus is visible and never trapped. Respect system shortcuts.
4. **Text and language.** Apply the largest supported text setting and Bold Text. Enlarge important symbols with text. Stack labels above values, relax fixed heights, collapse columns and permit vertical scrolling. Preserve primary information before decoration. For constrained custom bars check the large content viewer where applicable. Test a long translation and a mixed-direction string such as “מסלול 12 · Gate B”. Use leading and trailing layout, native formatting and paragraph direction. Mirror navigation affordances. Preserve numeral order, logos and universal marks. Check cursor movement, selection and paste.
5. **Perception.** Use [measurement notes](references/measurements.md) for the relevant platform. Check light, dark, Increase Contrast, Reduce Transparency and Differentiate Without Color. Supplement status colors with text or shape. For charts supply units, trend summary and navigable values. Make speech and meaningful sounds available through captions, visible feedback or transcripts as appropriate. Describe key visuals in video.
6. **Motion and time.** Reduce or replace zoom, parallax and repetitive animation when Reduce Motion is enabled. Keep the same final state understandable. Ensure an important action remains available beyond a transient banner. Test paused, interrupted and resumed states.

## Report evidence

For each barrier provide **task → environment → steps → observed result → consequence → proposed change → retest result**. Mark each check passed, failed, untested or inapplicable with a reason. Distinguish code inspection, design predictions, automated findings and direct interaction. Test with people who use the access methods where possible. Do not claim compliance or App Store feature support based on visual inspection or a calculator. For an actual declaration check current App Store Connect criteria and all common tasks.

Example — a chart row shows only a red arrow and “3”. Expose “Wait time, 12 minutes, up 3 minutes since noon” as one summary and keep “View History” separately actionable. With large type stack the trend under the value. Verify the trend remains understandable without color and that VoiceOver can open history and return.

Review [common tasks](https://developer.apple.com/videos/play/wwdc2025/224/?time=58), [inclusive design](https://developer.apple.com/videos/play/wwdc2025/316/?time=235), [adaptive layout](https://developer.apple.com/videos/play/wwdc2024/10074/?time=360) and [bidirectional editing](https://developer.apple.com/videos/play/wwdc2025/222/?time=569).

## Apple guidance

[accessibility](https://developer.apple.com/design/human-interface-guidelines/accessibility) · [voiceover](https://developer.apple.com/design/human-interface-guidelines/voiceover) · [inclusion](https://developer.apple.com/design/human-interface-guidelines/inclusion) · [typography](https://developer.apple.com/design/human-interface-guidelines/typography) · [gestures](https://developer.apple.com/design/human-interface-guidelines/gestures) · [right to left](https://developer.apple.com/design/human-interface-guidelines/right-to-left) · [charting data](https://developer.apple.com/design/human-interface-guidelines/charting-data) · [motion](https://developer.apple.com/design/human-interface-guidelines/motion)
