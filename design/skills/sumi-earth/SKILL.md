---
name: sumi-earth
description: Use when a screen, page, app or document should follow the Sumi Earth design system, also called Field Notes or Sumi, the Japanese brush-and-ink look on warm paper with Paper and Night themes. Use when a project's docs name Sumi Earth.
---

# Sumi Earth 1.1

This is a look. Decide what belongs on the screen first, with `interface-design`; then dress it from here.

Read [DESIGN.md](DESIGN.md) before choosing anything. It is the whole rule set.

| To build | Take |
|---|---|
| A web page | `kit/tokens.css` for every colour and font, `kit/fonts/`, and components from `kit/sumi.css`. `kit/index.html` shows them working |
| An iPhone, iPad or Mac app | `apple/Theme.swift` and the Newsreader font beside it. Apple's own controls and text sizes, tinted persimmon |
| A picture | `art/fuji.jpg` in Paper, `art/night.jpg` in Night. They are the only two; use one or none |

`kit/sumi.js` is 3 MB and only draws brush textures and icons. For one painted button, use `art/brush.css` (22 KB) and `<button class="brush">` instead. It masks the paint behind the label, never the label.

The pictures have the sun or moon at the left. On a wide screen fade the picture into the paper behind the name; below about 1100px put it above the name.

## How much of it to use

- **Painted brush button:** the one main action in a view. In a list, the likely action of each row is a plain button filled with `--tea-grain` at low opacity, with 10px corners and no brush edge. Its opposite is plain text, and opening something is an underlined link.
- **Picture:** where a page opens or is empty. Working screens go without.
- **Seal, handwriting, Japanese inscription:** only when the content itself has a personal note or a mark to show.

## Known gaps

- The supplied fonts have no shekel sign and no Hebrew. Say the currency in words, or ask which font to add.
- There is no icon set for Apple platforms: use SF Symbols.
