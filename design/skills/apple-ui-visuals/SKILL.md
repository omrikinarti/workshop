---
name: apple-ui-visuals
description: "Specify or fix visual hierarchy, type, color, dark mode, SF Symbols, spacing, motion, scroll edges and Liquid Glass in Apple interfaces. Use for styling components or migrating an existing design system. For launcher artwork use apple-app-icons."
---

# Build the visual system around content

Inspect the screen at actual size with real data. Check the UI framework, deployment target, brand constraints, existing tokens and appearance overrides. Compare the current result to standard components for that OS. For a migration, start with an unmodified system control in a preview and remove redundant custom backgrounds incrementally. Preserve usable earlier-OS styling.

If the project has a brand or design system, settle the conflicts with [brand systems](references/brand-systems.md) before styling anything. [BrandTheme.swift](examples/BrandTheme.swift) shows role-based colors, a brand title face that still scales, a tinted system button, and glass with a fallback for older systems. See it in [light](examples/light.png) and [dark](examples/dark.png). The pictures use the system font because the brand face is not bundled.

## Resolve in this order

1. **Hierarchy.** Describe the first three things someone should notice. Lay them out in grayscale. Choose a shared leading edge and use proximity, section headings and whitespace to group. Align numerals for comparison. Respect safe areas for controls while allowing appropriate imagery to extend. Check the first and last scroll positions. Use concentric nested corners where adjacent contours should follow one another. Verify optically at small sizes.
2. **Type.** Assign semantic styles by role. Start with title, body and secondary information, then justify exceptions. Use system styles or scale custom fonts against the corresponding style. Check weight, baseline, line breaks and script coverage. Let rows grow, wrap and stack. Move text outside busy artwork if crops or localized titles obscure it. Reserve truncation for recoverable, secondary information.
3. **Color.** Map surface, primary and secondary text, separator, selection, accent and destructive roles to semantic colors. Specify appearance variants for custom colors. Let system backgrounds distinguish base and elevated surfaces. Test light, dark and increased contrast, including selected and disabled states. Reinforce status with a word or shape. Use tint sparingly to identify the priority action.
4. **Interface icons.** Pick the familiar action symbol, matching adjacent font weight and optical scale. Check its availability, localization, rendering mode and restrictions in [SF Symbols](https://developer.apple.com/sf-symbols/). An outline often suits a toolbar. Let standard components choose selected variants. Use a visible word for ambiguous actions and supply an accessible name. Inspect a custom glyph for optical centering, independent of hit area.
5. **Interaction.** Specify the idle, pressed, focused, selected, busy and unavailable states that apply. Define what each transition explains. Use a source-linked transition to preserve location, allow interruption and provide an immediate or reduced-motion alternative. Pair variable symbol rendering with a spoken value and a stable end state. Avoid decorative loops on repeated actions.

## Decide the material per surface

| Surface | Decision | Failure test |
| --- | --- | --- |
| Rows, article, dashboard cards, content background | Use system backgrounds, standard materials or direct content. Allow transient system effects on an active slider or switch. | Remove repeated glass. Can grouping survive on spacing and alignment alone? |
| Navigation and floating controls | Use native bars and controls first. Keep related actions in one group. Use regular Liquid Glass for supported custom functional elements with variable backdrops or significant text. | Scroll fine text and high-contrast artwork under the bar. Check scroll edge treatment and legibility. Avoid glass on glass. |
| Photo or video overlay | Consider clear glass only when retaining the media is important and controls remain bold and legible. On bright media try Apple's suggested 35% dark dimmer, then measure. | Test white frames, dark frames and cuts. Skip extra dimming on sufficiently dark media or AVKit controls that already dim. Revert to regular if unreliable. |
| Unsupported OS, custom renderer or web | Use available standard surfaces or legible opaque fallbacks, semantic controls and native focus behavior. | Disable blur, transparency and animation. Verify the same task remains possible. |

A bright photograph behind a story headline is a content problem. Move the title below the picture or test a local gradient across all crops. The 35% media-control suggestion does not establish headline contrast. For a long list, start with system scroll edges. Use a firmer boundary where alignment demands a clear cutoff. Apply one scroll edge treatment per view. In a split view each pane may have its own. Align the heights of adjacent treatments.

## Return a specification or working change

Give a compact table of **component, content role, style or token, state change, fallback, evidence**. Show the revised screen or patch and name the remaining checks. Test an empty screen, dense content, long translation, largest text, Reduce Transparency, Increase Contrast and Reduce Motion. Distinguish measured pixels from suggested starting values. Avoid inventing a universal radius, type ladder or spacing grid.

Watch [grouping and scroll edges](https://developer.apple.com/videos/play/wwdc2025/356/?time=541), [material variants](https://developer.apple.com/videos/play/wwdc2025/219/?time=781) and [symbol rendering](https://developer.apple.com/videos/play/wwdc2025/337/?time=139). Use the project's matching [Apple templates](https://developer.apple.com/design/resources/) and [type resources](https://developer.apple.com/fonts/).

## Apple guidance

[materials](https://developer.apple.com/design/human-interface-guidelines/materials) · [color](https://developer.apple.com/design/human-interface-guidelines/color) · [dark mode](https://developer.apple.com/design/human-interface-guidelines/dark-mode) · [typography](https://developer.apple.com/design/human-interface-guidelines/typography) · [layout](https://developer.apple.com/design/human-interface-guidelines/layout) · [icons](https://developer.apple.com/design/human-interface-guidelines/icons) · [sf symbols](https://developer.apple.com/design/human-interface-guidelines/sf-symbols) · [motion](https://developer.apple.com/design/human-interface-guidelines/motion) · [buttons](https://developer.apple.com/design/human-interface-guidelines/buttons)
