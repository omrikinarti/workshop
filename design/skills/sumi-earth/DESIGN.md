---
name: "Field Notes · Sumi Earth"
version: "1.1.0"
description: "A Japanese brush and ink interface on warm paper, with restrained seasonal colour and softly rounded forms."
colors:
  paper: "#F8E9D1"
  card: "#FFF2DC"
  text: "#342219"
  primary: "#743519"
  selection: "#E5BA77"
  accent-blue: "#245475"
  accent-green: "#265941"
  accent-yellow: "#FFCB3B"
  accent-pink: "#F6A6A8"
  error: "#9A251A"
---

# Field Notes · Sumi Earth 1.1

Design every screen as a page in the same field journal. Start with the pale gold around the sunrise on Mount Fuji. Let the reader see warm paper between elements. Use dark sumi for reading, persimmon for the main action, and small areas of colour to explain what happened.

## Rules that apply everywhere

1. **Never use a coloured sidebar or an accent rail.** Navigation shares the page surface. Do not add a strip down the side of an alert, toast, card, callout, list item, selected row, quotation, chart panel or form group. This includes logical borders, inset shadows, gradients and pseudo-elements that simulate a stripe. Use spacing to separate columns.
2. **No decorative bars along an edge.** Give fields a uniform 1px perimeter. No coloured bottom border, lower glow, strip above a card or heavy underline under a tab, button, label or heading. A fine text underline is appropriate for an inline link. A progress bar must represent an actual changing quantity.
3. **Soften the corners.** Use 10px on fields and buttons, 14px on panels, and 18px on dialogs. Keep the radius consistent through hover, error, focus and disabled states. Preserve the true ends of data marks and the contours of artwork.
4. **Let colour support meaning.** Identify an alert with an icon, a short bold sentence, and one useful next step. A faint, full-area wash can sit behind the content. Keep the meaning clear in monochrome.
5. **Keep the paper dominant.** Default actions are persimmon. Blue and sakura are accents. Reserve pure white for tiny highlights in artwork. Never wash text, icons or hit targets with a texture mask.

These rules take precedence over earlier Field Notes studies and historical screenshots. Use them for new components, third-party controls, empty states, mobile layouts and Night mode.

## Colour

Use the CSS variable named in the first column. Each theme has its own palette. For code, use `kit/tokens.json` or `kit/tokens.css`. Apply `data-theme="light"` or `data-theme="dark"` to the document element. Without an explicit choice, CSS follows the system colour scheme.

| Token | Paper | Night | Role |
| --- | --- | --- | --- |
| `--paper` | #F8E9D1 | #251B16 | Continuous page ground, including navigation |
| `--card` | #FFF2DC | #33251D | Raised sheet, field or dialog |
| `--sunk` | #EFDBB9 | #1D1511 | Recessed or read-only area |
| `--text` | #342219 | #FBEBD0 | Reading ink and heading |
| `--muted` | #684F3F | #D6BFA2 | Secondary text and help |
| `--line` | #D8BE98 | #624533 | Quiet structural hairline |
| `--field` | #886648 | #C19C77 | Even control perimeter |
| `--earth` | #743519 | #FFBC86 | Persimmon action, link, focus |
| `--on-solid` | #FFF3DF | #24150E | Labels over strong ink |
| `--tea` | #603D28 | #ECC288 | Supporting controls and subheads |
| `--tea-grain` | #E5BA77 | #9B642D | Selection wash, partially transparent |
| `--blue` | #245475 | #A3D7FF | Fuji blue for the assistant and citations |
| `--green` | #265941 | #9DD9AD | Pine for verification and success |
| `--ochre` | #734500 | #FFDA71 | Readable sun ink for human attention |
| `--clay` | #8C354A | #FFBBC1 | Sakura ink for annotations and time |
| `--danger` | #9A251A | #FF9D8B | Vermilion for failure and destructive actions |

Each pigment has an ink, a `-soft` stroke and a `-grain` wash. The last two are intended for marks and fills. Use a dark label (#352304) on the bright sun button (#FFC735) in both modes. In Night mode, place peach and pale ink on smoky umber. Preserve genuine colour in the illustrations.

## Type and lettering

| Use | Typeface | Size and line height | Weight |
| --- | --- | --- | --- |
| Cover title | Original brush wordmark | Scale in proportion | Artwork |
| Page title | Newsreader | 36px / 1.15 | 400 |
| Section title | Newsreader | 28px / 1.2 | 400 |
| Large metric | Newsreader | 44px / 1 | 400 |
| Reading introduction | Newsreader | 17px / 1.55 | 400 |
| Body and controls | Inter | 15.5px / 1.55, buttons 14px | 400 to 600 |
| Label and help | Inter | 13px / 1.3, help 12.5px / 1.45 | 500 or 400 |
| Index and numbers | IBM Plex Mono | 11px with 0.08em tracking, data 12–13px | 500 |
| English margin note | Caveat | 19–24px / 1.15 | 500 |
| Japanese inscription | Yuji Boku | 24–40px / 1.15 | 400 |

Reserve handwritten letters for a brief personal note, section number or inscription. Keep labels, instructions, measurements and error text in reading faces. Set Japanese text as real text with `lang="ja"`. Use vertical writing only for a short inscription with a nearby translation. The supplied Yuji Boku font is a subset. Provide a Japanese fallback for new copy.

## Composition and materials

- Work on a 4px rhythm. The spacing scale is 4, 8, 12, 16, 20, 24, 32, 44 and 64px. Use 8px between a label and control, 16px between related fields, 20–24px panel padding, and 32–64px between sections.
- On a wide screen use a centred page up to 1160px, with 20–24px gutters. Place context in a quiet margin when useful. Keep navigation, metrics and content on the same sheet. Use open space or fine neutral row dividers.
- At narrow widths stack groups in reading order. Move a margin note above its section. Allow actions to wrap between controls. Keep one main action within reach. Give wide tables a local scroll area. The document itself must fit at 320px.
- Use the warm paper texture at low opacity. Mask only the paint layer of a button or wash. A broad dense centre carries the label. A brush tip can taper beyond the centre. Keep shadows for lifted notes and overlays.
- Use one small nature study where it helps a page breathe. Carry the sunrise and crane across the cover. Keep illustrations clear of plotted values, controls and text. The red seal is an identity mark.

| Radius | Token | Apply to |
| --- | --- | --- |
| 6px | `--radius-xs` | Tags, keycaps, small colour samples |
| 10px | `--radius-sm` | Text fields, selects, buttons, chips, tabs, rows, toast |
| 14px | `--radius-md` | Cards, panels, alerts, composer, note |
| 18px | `--radius-lg` | Modal, popover, screen frame |
| Circle or capsule | `--radius-pill` | Round icon control, avatar or switch |

## Component behaviour

**Forms.** Put a persistent label above each control. Use the card surface, 1px field outline, 10px corners and no inset shadow. When a field contains an icon or submit button, the wrapper owns the perimeter. Its internal input is borderless. Keyboard focus uses a 2px persimmon outline around all four sides with a 3px gap. An error changes all four edges to vermilion and offers a repair. Set `aria-invalid` and associate help with `aria-describedby`. Maintain the focus indicator during errors.

**Actions.** Use one strong action per group. Use a lighter wash for secondary actions and plain text for a quiet action. The eight treatments are Primary, Secondary, Quiet, Fuji, Pine, Sun, Sakura and Danger. Use `fn-btn--primary` alongside the four accent variants. Regular buttons have a 44px minimum height. Provide a 44px touch target around compact icons. Preserve an accessible name while busy. Disable repeat submission.

**Alerts and feedback.** Use a 20px symbol, 10px gap, 12–16px padding and room for text to wrap. Place the optional action after the message on a phone. Info uses Fuji, success uses pine, a request to the user uses sun, and failure uses vermilion. Pair transient confirmations with a real Undo action when possible. Use `role="status"` for routine results and `role="alert"` for urgent failures.

**Navigation and lists.** A selected item receives a tea wash and stronger label. Keep `aria-current`, `aria-pressed` or `aria-selected` aligned with the component's semantics. Preserve keyboard navigation, including arrow keys for a tablist. Keep focus visually distinct from selection. Restore focus on dialog dismissal.

**Charts.** Start a categorical series with persimmon, then Fuji, pine, sun and sakura. Maintain the same series order across linked views. Use the five-step tea scale for quantities and the warm-centred pink-to-blue scale for departures from target. Bars start at zero. A fine stroke shows the measured value. An area wash may fade beneath it. Add direct labels, different point shapes, units, an accessible table and a keyboard alternative to hover. The sun in the lake chart follows the selected day.

**Motion.** Use a 150ms response for hover. The 500–600ms drawing and fade effects are for occasional introductions. Under reduced motion, show the final state without drawing delays. Never delay input or reading while an effect plays.

## Starting a new screen

Copy the kit together with its fonts. The CSS imports its tokens. The local script installs the brush masks and exposes `window.FieldNotes` for icons, marks and charts. Use a normal deferred script. Apply `fn-root` to the body or a single wrapping container.

```html
<link rel="stylesheet" href="./kit/sumi.css">
<script defer src="./kit/sumi.js"></script>
<main class="fn-root">
  <section class="fn-card">
    <div class="fn-field">
      <label class="fn-label" for="name">Notebook name</label>
      <input class="fn-input" id="name" aria-describedby="help">
      <span id="help" class="fn-help">Shown above your entries.</span>
    </div>
    <button class="fn-btn fn-btn--primary" type="button">Save changes</button>
    <div class="fn-alert fn-alert--success" role="status" hidden>
      <span aria-hidden="true" class="fn-mark fn-mark--check fn-mark--green"></span>
      <div><strong>Saved</strong>Your notebook is up to date.</div>
    </div>
  </section>
</main>
```

For working behaviour, begin with `kit/index.html`.

## Acceptance checklist

- Compare Paper and Night at mobile and desktop sizes. Inspect the normal, error, focused, busy and disabled states.
- Verify the absence of coloured sidebars, narrow edge accents, inset stripes, underline bars and double borders. Inspect pseudo-elements too.
- Verify a consistent 10px field radius, all four field edges, 14px cards and 18px frames. Keep focus visible without clipping.
- Check real paint behind labels, including areas with reduced opacity. Target 4.5 to 1 for ordinary text and 3 to 1 for large text and essential non-text boundaries.
- Exercise keyboard navigation, reduced motion, 200% zoom, empty data, long labels and form recovery. Verify that colour alone never carries the decision.
