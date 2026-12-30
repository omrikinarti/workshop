# Combine a brand system with Apple's

Most brand systems are written for the web. Let the brand decide how things look and Apple decide how they behave. Read the brand's own rules first, write down each conflict, settle it once, and reuse the answer in every screen. The project's written rules win over the defaults below.

| Question | Default answer | Why |
| --- | --- | --- |
| Typeface | Brand face for names and headings. System font for body text, controls and data. | The system font carries Dynamic Type, optical sizes and many scripts. Scale the brand face with `relativeTo`. |
| Color | Map brand colors to roles: surface, text, secondary text, action, text on action. Give each a light and a dark value. | Views that use roles survive dark mode and rebrands. |
| Control size | Keep the platform's size: 44 pt on iPhone and iPad, about 28 pt on the Mac. | A web kit's 44 px rule makes a Mac window look oversized. |
| Corner radius | Brand radius on cards and custom panels. Leave system bars, sheets and buttons alone. | System shapes are concentric with the hardware and the window. |
| Glass | Bars and floating controls only. Never rows, cards or the page. | Glass marks the layer that floats above content. |
| Texture and illustration | Content layer only, clear of text. Fade it out before the text begins. | Bars pick up their color from what scrolls beneath them. |
| Primary button | The system's prominent style with the brand color as its tint. | Pressed, focused, disabled and inactive states come free. |

Then check four things.

1. **Measure every text pair** in both appearances against the background it really sits on, aiming for 4.5:1 at body size. Brand palettes often include a faint text color that fails at body size. Keep it for lines and drop it for text.
2. **Set the label color on tinted buttons.** A dark-mode tint is often pale, and a white label disappears on it.
3. **Look at an inactive Mac window.** Prominent buttons lose their tint there. That is expected.
4. **Test art at every width and in both appearances.** A light and a dark picture have different bright spots, so a title that clears one can collide with the other.

[BrandTheme.swift](../examples/BrandTheme.swift) shows the color, type, button and glass rows in code.
