# Hand a design to other agents

Use this when separate agents plan, build and review. They often run where nobody can answer a question, without your personal skills or a browser. So the design is settled with a person first, and travels as files.

```text
person + Claude ──> screens.md + screens.html ──> planner ──> builder ──> reviewer ──> person compares
     (design)            (approved, committed)     (split)     (build)    (report)       (pictures)
```

## The two files

Commit both beside the plan.

- **`screens.md`**: the note from `interface-design`. Its "On screen" table lists every element, what it says and why it is there.
- **`screens.html`**: the approved screens on one page, in every state the note names, at phone and desktop size. For an app that is not a web page, it is a picture to build from, not code to copy.

Also commit the design system's rules and its colour and font files, since the agents can read only what is in the project.

## What to tell each agent

Paste these into the agents' instructions.

**Planner**

> `screens.md` and `screens.html`, when they are there, are an approved design. Do not edit or redesign them. Every row of the note's "On screen" table belongs to exactly one task, which names the row and lists both files. If something cannot be built as drawn, stop and ask the person.

**Builder**

> When your task lists an approved design, build the rows it names, with their wording and order, and nothing else that people would see. Take every colour and font from the design system's files. If the design and the real data cannot both hold, say so. If that changes what a person can do, stop and ask.

**Reviewer**

> When the task lists an approved design, compare the change with the rows it names. Report anything missing, reworded or reordered, and anything people would see that the design does not have. Do not judge the design itself: it is approved.

## Before you accept the work

Run the built app and take pictures at phone and desktop size, light and dark. Put them next to `screens.html` and list each difference. The person decides which to fix.

## How far this has been tried

It comes from a private setup where separate agents plan, build and review. In one trial, a reviewer with these rules found both differences planted in a change. A whole project has not been run this way yet.
