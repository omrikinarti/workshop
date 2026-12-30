---
name: apple-ui-navigation
description: "Choose and adapt navigation, tabs, sidebars, split views, search, toolbars, windows and back behavior for iPhone, iPad, Mac, Watch, Apple TV or Vision Pro. Use for information architecture, multiwindow workflows or platform ports."
---

# Map destinations, commands and return paths

Read [platform checks](references/platforms.md) for each target before prescribing chrome. Check actual minimum OS, window constraints and available SDK. Identify the top tasks and the data that must survive a transition. Sketch a route map with stable object identities, not screen coordinates.

## Start with less navigation

Count the places first. One place needs no tabs and no sidebar. Two to five peers that people switch between often suit tabs. Many collections, or a hierarchy, suit a sidebar with a list and detail. Decide this separately for each platform, since a wide window may need fewer levels than a phone.

Rules from Apple's pages that change layouts most often:

- Tabs hold places, never actions. Avoid a number of tabs that spills into More.
- Keep a sidebar to two levels, and put nothing critical at its bottom edge.
- Keep toolbar groups to three or fewer, with the primary action on the trailing side.
- Every Mac toolbar item also needs a menu bar command, because people can hide the toolbar.
- Do not use the app's name as a window title. Aim for under 15 characters.

[AdaptiveNotes.swift](examples/AdaptiveNotes.swift) keeps one selection and one search across widths, puts Add in the toolbar, and handles a deleted item. This is its [wide layout](examples/wide.png).

## Classify every proposed entry

| Intent | Starting choice | Guard against |
| --- | --- | --- |
| Move among independent, frequently used areas | Small stable set of labeled tabs where supported | An Add tab, overflow, hiding empty areas or tabs that change order by state |
| Browse numerous collections or hierarchy | Sidebar with groups and disclosure, typically up to two visible levels, plus detail | Repeating every nested item or forcing a sidebar in a narrow window |
| Inspect an item and return | Push in a stack or select a detail pane | Losing the selection, filter or scroll anchor |
| Switch a closely related view of the same content | Local picker or segmented control if labels fit | Global tabs for a sort order, or clipping at large type |
| Trigger a command | Button on the object or toolbar, grouped by purpose and frequency | Sole access through a gesture or context menu |
| Search | Dedicated destination for primary app-wide search or scoped field for local refinement | Unclear scope, leaked private history or clearing the query on return |
| Finish a bounded task | Titled sheet with commitment and exit behavior | Stacking sheets or using a modal for ordinary drill-down |

1. Give each destination a concise name that also makes sense as a title. Pair text with an immediately recognizable symbol. Preserve system Back and its gestures. If a tab has no data, explain the empty state in place.
2. Define per-window state. Capture destination, path, selected object, query, filters, scroll anchor, draft and focused control as applicable. Store only what is appropriate to restore. Decide what switching tabs, opening a link and relaunching restore.
3. Draw wide, intermediate and compact arrangements. Collapse panes according to actual room for content and type. Keep the same selected object foremost. Expand from the active path and highlight each parent. Provide an obvious way to recover hidden panes.
4. Keep frequent actions visible. Move less common ones to More or the appropriate menu. Test the longest localized toolbar when window controls take space. Expose keyboard shortcuts to frequent commands where supported and respect system shortcuts.
5. Specify deep link behavior for a cold launch, an already-open object, a missing object and an interrupted edit. Preserve unsaved work. Define a useful parent or safe return destination. Avoid creating a second window on every activation.

## Test a search in context

Compare searching the whole library with filtering a folder. Name the active scope even after typing hides the placeholder. When appropriate, show removable recent searches before typing, completions that follow the typed prefix, and visible filters after results appear. Keep filters discoverable even if expert users can enter tokens. Check clearing a token, clearing the query, dismissing search and coming back from a result separately. For sensitive material omit history. See [search refinements](https://developer.apple.com/videos/play/wwdc2026/292/?time=630).

## Deliver and test

Return a route diagram and transition table with **event, state before, visible result, retained state, recovery**. For implementation work, update navigation and restoration logic and run equivalent transitions. Verify disabled, empty and error states, keyboard and assistive focus. Record observations separately from proposed tests.

Example — while editing Note 7 in Projects → Fieldwork, narrow the iPad window. Keep Note 7 and the draft visible. Back reaches the filtered Fieldwork list at Note 7. Reopen the note and widen the window. Highlight Fieldwork and Note 7 together. If the note was deleted elsewhere, offer to save the draft as a copy and show the surviving parent. This retention policy is a product decision.

See [moving Add out of tabs](https://developer.apple.com/videos/play/wwdc2025/359/?time=331) and [continuity across platforms](https://developer.apple.com/videos/play/wwdc2025/356/?time=814).

## Apple guidance

[tab bars](https://developer.apple.com/design/human-interface-guidelines/tab-bars) · [sidebars](https://developer.apple.com/design/human-interface-guidelines/sidebars) · [split views](https://developer.apple.com/design/human-interface-guidelines/split-views) · [toolbars](https://developer.apple.com/design/human-interface-guidelines/toolbars) · [searching](https://developer.apple.com/design/human-interface-guidelines/searching) · [segmented controls](https://developer.apple.com/design/human-interface-guidelines/segmented-controls) · [modality](https://developer.apple.com/design/human-interface-guidelines/modality) · [windows](https://developer.apple.com/design/human-interface-guidelines/windows)
