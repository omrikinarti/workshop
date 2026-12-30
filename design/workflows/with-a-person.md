# Design a screen with a person

One session, one person who can answer questions. `interface-design` runs this; the table shows what to expect from it.

| Step | Claude does | You do |
|---|---|---|
| 1. Note | Writes who the screen is for, its main job, the usual case and the exceptions, in `screens.md` | Correct what is wrong |
| 2. Structure | Shows two or three arrangements as plain sketches and recommends one | Choose one, and answer the questions only you can answer |
| 3. Contents | Lists every element with its reason. What has none is left out | |
| 4. Look | Applies the design system | |
| 5. Check | Looks at pictures at phone and desktop size, does the main job, then has it judged by an agent that did not build it | Ask for changes, or say yes |
| 6. Learn | Puts each correction in the layer it belongs to | Agree before a shared file changes |

Nothing is styled before step 4, because changing an arrangement is cheap while it is a sketch.

## Where a correction goes

| You say | It belongs in |
|---|---|
| "Our buttons are never red" | The design system |
| "Drivers only see this after 5 pm" | This product's `screens.md` |
| "Stop repeating the total under every list" | `interface-design` |

## An existing screen

Claude first takes pictures of it, uses it, and lists what people rely on. Everything on that list stays, or is named with the reason it went. A change that adds, removes or moves nothing, such as a new colour, skips straight to the edit and the check.
