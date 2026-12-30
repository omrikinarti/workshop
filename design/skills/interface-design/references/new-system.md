# Make a design system

A system records answers, so that nobody has to decide them again. Judgment that holds for any product stays in the skill; the system holds only what is particular to this look.

Work from something real. Take one actual screen of the product, with its real content:

1. Settle its structure with steps 1 to 3 of the skill. Nothing is styled yet.
2. Render that one structure in two or three different looks. The owner chooses. If nobody can answer, choose, and say why.
3. Write down what the chosen screen does.

For a screen that people use daily, let the character come from how the content itself is shown: the shape of the data, the lettering of the figures, the composition. Ornament around the content wears out.

## The files

**`tokens.css`**: every colour and font the system allows, as variables, for light and dark. Name them by role (`--text`, `--action`, `--danger`), not by appearance. Include every font file, and say what it covers: scripts, currency signs, numerals. An automatic check can read this file.

**`components.css`**, once something is used twice: the parts, using only the tokens.

**`DESIGN.md`**: one page. Agents that build or review read this file.

1. The idea in two sentences: what it feels like, and what it is never.
2. Up to nine rules that a person could check by looking. "Square corners everywhere", not "clean and modern".
3. Type: each size, where it is used, and the largest.
4. Colour: what each role means, and what may never use it.
5. Spacing, corners, row and control heights.
6. The one strong treatment, and how often it may appear in a view.
7. Imagery and ornament: which files exist, when one appears, and what to do without one.
8. Platform notes: what gives way to Apple's or the web's own controls.
9. The reference screen: the path to the real one it came from.

## Check it before calling it done

- Measure text on every surface it can sit on, in light and dark: 4.5 to 1, or 3 to 1 for large text and control edges.
- Render the reference screen with text at 200%, with a value missing, and with the fallback fonts.
- Build a second, different screen using only these files, or have someone else build it. Each time something had to be invented, the system has a gap: fill it or say it is open.
