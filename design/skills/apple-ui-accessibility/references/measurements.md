# Measurement notes

From Apple's [Accessibility HIG](https://developer.apple.com/design/human-interface-guidelines/accessibility). Check for updates when doing release work. These are points on Apple platforms. Never substitute image pixels or CSS pixels without establishing scale and platform rules.

| Platform | Custom text default / minimum (pt) | Control default / minimum (pt) |
| --- | --- | --- |
| iOS and iPadOS | 17 / 11 | 44×44 / 28×28 |
| macOS | 13 / 10 | 28×28 / 20×20 |
| tvOS | 29 / 23 | 66×66 / 56×56 |
| visionOS | 17 / 12 | 60×60 / 28×28 |
| watchOS | 16 / 12 | 44×44 / 28×28 |

Prefer system type styles and start with the defaults for custom designs. The lower bounds do not guarantee legibility or comfortable activation. Account for spacing, posture and mis-taps near destructive commands. A small glyph can sit inside a larger button. Check the live hit region, including padding and overlaps. Apple suggests aiming for at least 200% text enlargement, or 140% on watchOS. Test real settings because different styles scale differently.

## Text contrast

The HIG lists 4.5:1 through 17 pt, 3:1 at 18 pt and a 3:1 bold row. This kit defaults conservatively to 4.5:1 for small text, including small bold text. State the standard, size, weight and threshold used. For web work apply the relevant [WCAG text contrast criterion](https://www.w3.org/WAI/WCAG22/Understanding/contrast-minimum.html) including its own large-text definition. A native points table is insufficient to classify web content.

For two opaque sRGB colors run from this skill's directory

```sh
python3 scripts/contrast.py '#767676' '#FFFFFF'
python3 scripts/contrast.py 888888 FFFFFF --minimum 3
```

The script compares unrounded ratios. Exit codes are 0 for pass, 1 for below threshold and 2 for invalid input. The formula follows [relative luminance](https://www.w3.org/TR/WCAG22/#dfn-relative-luminance). A pass describes only that pair.

For translucency, variable imagery, wide gamut or materials, inspect the final rendered result with appropriate color management. Capture the same region at rest, during scroll and over the brightest, darkest and busiest frames. Inspect the local background behind the text rather than averaging the whole image. Avoid sampling antialiased text edges. Measure resolved sRGB pairs only if they can be isolated reliably. Record the weakest result for each appearance. If the background remains unpredictable, move the label or provide a stable backing and retest.
