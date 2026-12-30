# Design in three layers

Ask Claude for a screen and it often starts with the styling: cards, badges, gradients, a cheerful heading. These skills make it settle what the screen is for first, and keep three kinds of decision apart.

| Layer | Skill | Decides |
|---|---|---|
| Judgment | [interface-design](skills/interface-design/SKILL.md) | What the screen is for, how it is arranged, what earns a place on it, how it is checked |
| Platform | the eight `apple-*` skills, or plain HTML on the web | How it behaves: navigation, controls, gestures, text sizes |
| Design system | [sumi-earth](skills/sumi-earth/SKILL.md), or yours | How it looks: type, colour, spacing, components, pictures |

Being able to read and use the screen comes before all three. Each layer can be swapped without touching the others: change the design system and the judgment stays the same.

## An example

A climbing gym's booking page, before and after. Claude was asked to improve it using `interface-design`. The gym is invented.

| Before | After |
|---|---|
| ![The original page: a gradient banner, four statistic tiles and a grid of cards](evidence/gym-1280-original.png) | ![The improved page: your classes on the left and a schedule by day on the right](evidence/gym-1280-version-3.png) |

## Install

For Claude Code, copy the skills into your personal skills folder. This skips any you already have.

```bash
git clone https://github.com/omrikinarti/claude-workshop.git
```

```bash
mkdir -p ~/.claude/skills && for s in claude-workshop/design/skills/*/; do n=$(basename "$s"); [ -e ~/.claude/skills/"$n" ] && echo "skipped $n" || cp -R "$s" ~/.claude/skills/"$n"; done
```

To use them in one project only, copy them into its `.claude/skills/` instead. Take what you need: `interface-design` works alone, and the Apple skills matter only for Apple apps. Then start a new session.

Other agents that read `SKILL.md` folders should be able to use them too. Only Claude Code has been tried.

## Use

Ask in your own words. The skills load when the request fits.

- "Design a screen where a shop owner approves refunds. Use Sumi Earth."
- "This page feels cluttered. Improve it without losing anything people use."
- "Make a design system for my product, starting from this screen."

The two workflows:

- [Design a screen with a person](workflows/with-a-person.md): from the request to a checked screen, in one session.
- [Hand a design to other agents](workflows/with-agents.md): when separate agents plan, build and review.

## The skills

| Skill | For |
|---|---|
| [interface-design](skills/interface-design/SKILL.md) | Any screen, on any platform, new or existing |
| [apple-ui-design](skills/apple-ui-design/SKILL.md) | An Apple app screen, or a whole flow |
| [apple-ui-navigation](skills/apple-ui-navigation/SKILL.md) | Tabs, sidebars, split views, search, windows |
| [apple-ui-visuals](skills/apple-ui-visuals/SKILL.md) | Type, colour, dark mode, symbols, materials, motion |
| [apple-ui-flows](skills/apple-ui-flows/SKILL.md) | Onboarding, forms, permissions, errors |
| [apple-ui-accessibility](skills/apple-ui-accessibility/SKILL.md) | VoiceOver, large text, contrast, right-to-left |
| [apple-ui-charts](skills/apple-ui-charts/SKILL.md) | Charts in Apple apps |
| [apple-ui-glanceable](skills/apple-ui-glanceable/SKILL.md) | Widgets, watch faces, Live Activities, notifications |
| [apple-app-icons](skills/apple-app-icons/SKILL.md) | App icons |
| [sumi-earth](skills/sumi-earth/SKILL.md) | A complete example system: Japanese brush and ink on warm paper |

![Sumi Earth in its Paper theme](skills/sumi-earth/preview/light.png)

To add your own look, follow [Make a design system](skills/interface-design/references/new-system.md) and put the result beside `sumi-earth` as another skill.

[apple-notes](apple-notes/) holds the research behind the Apple skills, a worked example and test prompts.

## Does it help?

In small tests, mostly yes. See [the results](evidence/README.md), including the one where Claude did better without it.

## Credits

See [CREDITS.md](CREDITS.md).
