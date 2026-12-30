# From Apple Design to design decisions

This is an independent synthesis of [Apple Design](https://developer.apple.com/design/). The kit targets people and agents who need to change an interface. Recommendations about prioritization, severity, test order and the fictional applications are editorial judgments. Apple’s pages remain the source for platform guidance and product requirements.

## Scope and evidence

- I followed the homepage’s featured design links and retrieved the [HIG](https://developer.apple.com/design/human-interface-guidelines/) landing document and 172 distinct linked topics. I extracted the primary text and mapped the hierarchy, then read targeted sections on layout, interaction, system surfaces, typography, accessibility, icons and platform behavior. The skills cite 58 distinct HIG topics directly. The [topic finder](../skills/apple-ui-design/references/topics.md) distinguishes these from the broader inventory.
- I indexed 154 distinct video URLs referenced in those HIG documents. The review below covers all six homepage features and ten additional sessions selected for the design tasks. I used Apple’s transcripts, chapter boundaries and sampled video frames, including closer checks of selected demonstrations. This was selective review. I did not watch every minute or every talk in the [video catalog](https://developer.apple.com/videos/design/).
- I checked [What’s New](https://developer.apple.com/design/whats-new/) and [Design Resources](https://developer.apple.com/design/resources/) for changing guidance and template availability. The retrieved sources span several releases, including material labeled WWDC26. Confirm any release-specific UI or API against the project’s SDK. Older talks are useful for design reasoning even when the chrome changes.
- The kit contains original guidance and links. Apple videos, transcripts, template files, fonts, symbols and source artwork remain outside the distribution.

## Six homepage demonstrations

| Evidence | What the demonstration changes in practice |
| --- | --- |
| [Design foundations from idea to interface](https://developer.apple.com/videos/play/wwdc2025/359/?time=295) | A collection app gains clarity as an action leaves the tab bar, the title becomes meaningful and sections get distinct jobs. Test the structure before investing in a palette. Recheck the [larger title and artwork](https://developer.apple.com/videos/play/wwdc2025/359/?time=871) under long translations. |
| [Get to know the new design system](https://developer.apple.com/videos/play/wwdc2025/356/?time=541) | The gap between command groups communicates purpose. Undo and Redo belong together while completion can stand apart. The [edge treatment](https://developer.apple.com/videos/play/wwdc2025/356/?time=722) depends on the pane and underlying content. |
| [Meet Liquid Glass](https://developer.apple.com/videos/play/wwdc2025/219/?time=840) | The media-control demo depends on what happens behind the controls. Test bright and dark frames. Avoid treating a still image of the material as a reusable color. |
| [Elevate the design of your iPad app](https://developer.apple.com/videos/play/wwdc2025/208/?time=185) | Mail and Music expose different navigation needs. Test selected content through resizing. In the [menu demonstration](https://developer.apple.com/videos/play/wwdc2025/208/?time=781), keeping inactive commands in place preserves learned locations. |
| [Say hello to the new look of app icons](https://developer.apple.com/videos/play/wwdc2025/220/?time=480) | Simplified overlapping forms leave room for materials. Compare the silhouette at small sizes and across masks before adding effects. |
| [Create icons with Icon Composer](https://developer.apple.com/videos/play/wwdc2025/361/?time=370) | Editable groups allow lighting and appearance adjustments after artwork export. The [preview workflow](https://developer.apple.com/videos/play/wwdc2025/361/?time=720) motivates separate checks for monochrome and circular crops. |

## Ten targeted sessions

| Session | Decision incorporated |
| --- | --- |
| [Principles of inclusive app design](https://developer.apple.com/videos/play/wwdc2025/316/?time=235) | Identify where the interaction assumes a capability. Offer equivalent routes and involve people who rely on them. |
| [Evaluate your app for Accessibility Nutrition Labels](https://developer.apple.com/videos/play/wwdc2025/224/?time=186) | Verify common tasks through completion, including onboarding and account steps. A passing control cannot establish app-wide support. |
| [Get started with Dynamic Type](https://developer.apple.com/videos/play/wwdc2024/10074/?time=360) | Change the layout axis when larger text competes with controls. Test related symbols and constrained bars independently. |
| [Enhance your app’s multilingual experience](https://developer.apple.com/videos/play/wwdc2025/222/?time=569) | An apparently correct mirrored screen can still fail during editing. Test cursor movement, selection, numerals and mixed scripts. |
| [Principles of spatial design](https://developer.apple.com/videos/play/wwdc2023/10072/?time=326) | Center critical information, minimize repeated movement and justify depth by its contribution to the task. |
| [What’s new in SF Symbols 7](https://developer.apple.com/videos/play/wwdc2025/337/?time=139) | Drawing paths can communicate a value. Supply an accessible equivalent and check fallback behavior on earlier systems. |
| [Design intuitive search experiences](https://developer.apple.com/videos/play/wwdc2026/292/?time=630) | Separate discovery, suggestions, scope and filtering. Test entering search with no query as carefully as full results. |
| [Live Activities essentials](https://developer.apple.com/videos/play/wwdc2026/223/?time=182) | Separate unchanging identity from updates. Plan a stale state for time-sensitive information and design for more than one presentation. |
| [Design widgets for the Smart Stack on Apple Watch](https://developer.apple.com/videos/play/wwdc2023/10309/?time=151) | Choose hierarchy for wrist-size layouts, then specify the context that makes a value timely. |
| [Design an effective chart](https://developer.apple.com/videos/play/wwdc2022/110340/?time=332) | The same data can imply different stories with different marks and ranges. Test extremes, gaps, comparable scales and a spoken path to the details. |

## Resolving apparent conflicts

**Clarity and immersion.** Extending artwork beneath a sidebar can preserve scale. Moving essential labels into that region risks obstruction. Keep text and interactive targets within the usable area and test them during motion. Compare [sidebars](https://developer.apple.com/design/human-interface-guidelines/sidebars) and [materials](https://developer.apple.com/design/human-interface-guidelines/materials).

**Familiarity and character.** [SF Symbols](https://developer.apple.com/sf-symbols/) and [platform fonts](https://developer.apple.com/fonts/) provide reliable defaults for interface controls. App identity has separate constraints. Check [symbol usage](https://developer.apple.com/design/human-interface-guidelines/sf-symbols) before choosing artwork, and use [Icon Composer](https://developer.apple.com/icon-composer/) for layered identity work. [Pass Designer](https://developer.apple.com/pass-designer/) and [Reality Composer Pro](https://developer.apple.com/reality-composer-pro/) address specialized production workflows beyond this kit.

**Agency and safety.** A confirmation costs attention every time. Prefer undo when recovery is reliable. Use an explicit confirmation when a consequential action cannot be reversed. A network timeout introduces a third case where the result is unknown. Check state before repeating the operation. This last recommendation is an engineering inference from the risk of duplicates.

## Design stories as prompts for experiments

The [Design Awards](https://developer.apple.com/design/awards/) and linked interviews supply case studies. [Art of Fauna](https://developer.apple.com/news/?id=dgmr27r7) motivates involving blind collaborators during design. [Is This Seat Taken?](https://developer.apple.com/news/?id=z12xq8fa) connects a smaller palette and clearer expressions to legibility. [grug](https://developer.apple.com/news/?id=ux44ymcr) describes a live preview of custom lettering in real sentences. Each suggests an experiment. None establishes a general rule to imitate a winning app.

## Maintaining the kit

Before a release, check the HIG topic’s platform notes and change log, compare the matching UI kit and test on supported OS versions. Favor current platform-specific guidance for available components over a detail in an older demonstration. Update the example, evidence link and regression scenario together. Recheck numeric defaults separately from recommendations about how to apply them.
