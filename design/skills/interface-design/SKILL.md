---
name: interface-design
description: Use when designing, building, restyling or reviewing anything people look at, such as an app screen, web page, dashboard, form or HTML document, on any platform and with any design system or none. Also use when a screen feels cluttered, generic or decorated, or when creating a new design system.
---

# Interface design

Decide what the screen is before deciding how it looks. This skill holds the judgment that is the same everywhere. It names no font, colour or component.

Three sources, each with its own say:

| Source | Decides | Where |
|---|---|---|
| The platform | Behaviour: navigation, controls, gestures, text scaling | Apple: the `apple-ui-*` skills. Web: HTML's own controls |
| The design system | Look: type, colour, spacing, components, imagery | The project's rules file, or a skill such as `sumi-earth` |
| This skill | Everything they leave open | Here |

People being able to read and operate it comes before all three. If the project has no design system, use the platform's own look. Offer to make one only if the person wants a look of their own: [references/new-system.md](references/new-system.md).

## Which steps

- The change adds, removes or moves nothing (a colour, a size, a wording fix): edit it, then do step 5.
- The screen already exists: "Start from what is there" below, then all the steps.
- Anything else: all the steps.

## Start from what is there

For a screen people already use, before the note:

1. Take pictures of it, at phone and desktop size, and keep them for comparing at the end.
2. Do the main job on it from start to finish, and one exception. Look at it loading, empty and failed too. Read the code or data behind every number, status and "Live" sign.
3. List what is wrong, worst first: it misleads or hides something the person needs; it loses work or blocks them; it takes extra steps; it is cluttered or looks like any other product.
4. List what people rely on: every action, filter, shortcut, warning, price and rule. Each stays, or is named in the note with the reason and where it went. An action used from the list stays reachable from the list.
5. Sort the look. The name, the typefaces, the main colour and its imagery with real content are the brand: keep them. Effects that could sit on any product are not.

Make the smallest change that fixes the list. Keep the structure when it already serves the main job, and write it as structure A.

## 1. Write the design note

Save it beside the work as `screens.md`, or where the project keeps plans. (Not `design.md`: on a Mac that is the same file as a design system's `DESIGN.md`.) Later steps, and other people who build or review, work from it.

```markdown
# <Screen or feature>
Who and when: <the person, the moment, the device>
Main job: <one sentence, one verb>
Usual case: <what happens most times, and the fewest steps that finish it>
Exceptions: <what is different about them, and the action they most likely need>
Know before acting: <deadlines, consequences, limits that change what the person does>
Kind: <tool: the same person opens it again and again to get something done | impression: someone meets it, often once, and decides what they think>

## Structures
A. <name>: <what is on screen, in order, and what a tap does>. Costs: <what gets harder>
B. ...
Seen elsewhere: <how one or two established products handle this same decision, and what fits here>
Chosen: <letter>, because <reason tied to the main job>

## On screen
| Element | Says or does | Earns its place by |
|---|---|---|

## While it works
Loading: <what holds the place>
Nothing there: <the words>
Failed: <the words, and the way to try again>
Saving: <what shows, and what stays on screen>
Each action: <can be undone | asks first, and says what will happen>

## Decisions for the owner
- <a choice that changes what the product does, what I assumed>

## Left out
- <idea that the request did not ask for>
```

## 2. Compare structures

Describe two or three that differ in what a person sees first and how they move, not in styling. Use the real content at its real length. Choose the one that finishes the usual case in the fewest steps while the exceptions cannot be mistaken for it. Things handled differently are usually set apart, not only marked.

If a person is there, show the structures as plain sketches with the owner decisions, recommend one, and wait for their choice. If nobody can answer, choose, and record it in the note.

## 3. Fill in "On screen"

One row for every element a person will see, including headings, labels, icons, badges, pictures and helper text. The last column says which of these it is:

- **Asked for**: quote the request or the content.
- **Helps the main job**: name the step, look or mistake it saves. A shortcut for the usual case, a grouping, the likely action for an exception and a fact from "Know before acting" all belong here, though nobody asked for them by name.
- **A state or the platform needs it**: name the state or convention.

Then go through the rows:

- A row that is none of these moves to "Left out", however small or easy to remove it is. Greetings, marks, theme switches, exports and summaries of what is already in view usually end there.
- Two rows that tell the person the same thing become one. Keep the more specific one: "Arrives Tuesday, 3 days late" also says "delayed".
- What is true of every item in a group is said once, for the group.
- A helpful row that commits money or sends something, in a form the request did not describe, stays when the person can undo it, and is listed under "Decisions for the owner". When it cannot be undone, only the listing stays.
- An **impression** opens with the answer: one or two sentences that settle what the reader came to decide, beside the action. The entries below give the proof, all in one consistent form, newest or strongest first.
- An **impression** also has one row for what people will remember, taken from the design system's own imagery, lettering or composition. It sits beside or behind the answer, never ahead of it: on a phone and on a laptop, the first screen shows the answer, the action and the first proof.
- A **tool** has no memorable row on its working screens. Its empty and first-run states may.

Then the words:

- A heading or label names the thing people look for: "Storage", "Backups".
- A button names its result: "Send invite", "Delete workspace". In a question before an action, the button repeats the action.
- Every number, status and "Live" sign has a source in the data or the request. One without a source goes to "Left out".
- A badge marks the exception. The usual state is plain text, or nothing.

Then fill in "While it works" from [references/behaviour.md](references/behaviour.md), if the screen loads, saves or opens anything.

The table is the whole screen. Build what is in it.

## 4. Apply the design system

Take the look from the system for the elements in the table. A system is a vocabulary: a component or ornament appears when a row calls for it.

- The strongest treatment the system has goes to one thing per view: the step that finishes the usual case. A view where everything is equally quiet has no answer to "what do I press?". When that step is a button in every row, the row buttons share one clear, lighter style, and the strongest goes to the main action that stands alone.
- The same kind of choice uses the same control. The same action has the same words, look and place in every row, group and dialog.
- Icons come from one set, drawn alike. An icon that adds nothing to its label is left out; emoji are for what people write.
- Controls repeated in every row stay lighter than that one thing, and still look like controls. Actions with different consequences look different: a person can tell opening, deciding and refusing apart without reading. The likely one carries more weight, and a slip cannot land on its opposite or on a neighbour's.
- When the system has no answer, or asks for an asset you do not have, use the nearest thing it does have and write the gap in the note. New values and new artwork are the owner's to add.

Build the states the content can really be in, light and dark if the system has both, and the narrowest and widest size it will be used at.

## 5. Look, then cut

Render it and look at pictures of it at phone and desktop size. First squint, or shrink the picture to a quarter: the groups, the order of importance and, for an impression, the character should still show. Then read the screen top to bottom against the table: every element has a row, every row is there. Then do the usual case and one exception as the person would, counting steps, and fix what slows them. Measure the sizes the system or platform sets for touch, such as row height and target size, on the phone and the tablet picture. If it loads or saves, use it slow, empty, with one item, and failed; double-click every action, and press Escape halfway. If it replaced a screen, put the two side by side and check the list of what people rely on. Last, take out what nobody would miss.

For a new screen, also have it judged by someone who did not build it: give [references/critique.md](references/critique.md), the pictures, the request and the design system to a fresh agent if you may start one. Otherwise go through that file yourself.

## 6. Report and learn

Tell the person what they get, the decisions that are theirs, and what you did not check. Put each correction they make where it will be found next time: a taste or brand point in the design system, a fact about this product in its note, a general point in this skill. Ask before changing a shared file.
