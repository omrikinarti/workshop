---
name: apple-app-icons
description: "Design, critique, prepare or hand off Apple app icons and Icon Composer layers, including masks, platform artwork and appearance variants. Use for launcher or App Store identity. For toolbar glyphs and other in-app symbols use apple-ui-visuals."
---

# Make a recognizable app icon

Determine the supported platforms, toolchain and existing brand assets. Identify one distinctive silhouette that expresses the product. Create two candidate reductions, for example a folded trail marker versus a detailed topographic map. Compare them at search-result size and in monochrome. Keep the one whose identity survives simplification.

## Draw the source

Use the matching [Apple template](https://developer.apple.com/design/resources/). Place the visual center by optical weight, leaving room for masks, depth and motion. Start with bold filled shapes, distinct edges and a clear relationship between foreground and background. Remove redundant text, tiny strokes, screenshots and ornamental detail. Avoid Apple hardware replicas. Apple prohibits SF Symbols and confusingly similar artwork for app icons, logos and trademark use. Draw an original mark.

| Platform | Source layout in pixels | Verify |
| --- | --- | --- |
| iOS, iPadOS and macOS | 1024 × 1024 | Rounded square mask, default, dark, clear light and dark, tinted light and dark |
| watchOS | 1088 × 1088 | Circular crop, contrast against black, optically centered at wrist size |
| tvOS | 800 × 480 landscape | Rounded rectangle, parallax layers and safe zone during focus movement |
| visionOS | 1024 × 1024 | Circular crop, layered depth, no false recess in the background |

These are HIG layout sizes. Check the target's current asset catalog and export requirements. Use unmasked layers and let the platform apply its crop.

## Build and deliver

1. For iPhone, iPad, Mac and Watch, prefer [Icon Composer](https://developer.apple.com/icon-composer/) where supported. The HIG also describes a nonlayered bitmap path. Check the resulting automatic segmentation closely, particularly on fine details. For TV and Vision use the appropriate platform asset workflow.
2. Separate shapes by intended depth and which edges should receive a shared effect. Use SVG for clean paths. Outline essential lettering. Export lossless transparent PNG for raster detail or effects that don't survive vector export. Name files in stack order. Keep simple background fills or gradients editable in Composer. Remove baked bevels, blurs, interlayer shadows and specular highlights.
3. Group pieces that should catch light together. Tune opacity and contrast after importing. Preview under moving light and at small sizes. Keep geometry recognizable across appearances. If two shapes merge when tinted, change tonal separation or negative space before adding detail.
4. Save the layered project as `.icon` when using Composer. Add it to Xcode, select the icon for the target and build. Verify actual Home Screen, settings, search and notification contexts where applicable. If only source art or a design plan is available, specify the remaining build and preview steps explicitly.

Return the selected concept and rationale, a bottom-to-top layer manifest with file format and effect ownership, per-platform exceptions, previews or available artifacts, and remaining risks.

**Example** — For a hiking log, make the background a deep teal fill. Export a single broad ivory trail bend as `01-trail.svg` and a contrasting summit diamond as `02-summit.svg`. Give the diamond separation from the bend even in grayscale. On Watch, pull the diamond toward center if the circular mask clips it. Retest in a grid of unrelated icons. The [trail](examples/01-trail.svg) and [summit](examples/02-summit.svg) layers are included, with a [preview](examples/preview.png) of both masks, one tone and two small sizes.

See [grid and masks](https://developer.apple.com/videos/play/wwdc2025/220/?time=140), [simplifying artwork](https://developer.apple.com/videos/play/wwdc2025/220/?time=318), [layer export](https://developer.apple.com/videos/play/wwdc2025/361/?time=370) and [delivery](https://developer.apple.com/videos/play/wwdc2025/361/?time=796).

## Apple guidance

[app icons](https://developer.apple.com/design/human-interface-guidelines/app-icons) · [sf symbols](https://developer.apple.com/design/human-interface-guidelines/sf-symbols) · [branding](https://developer.apple.com/design/human-interface-guidelines/branding)
