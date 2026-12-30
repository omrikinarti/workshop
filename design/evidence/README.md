# Test results

Small tests, run with Claude in December 2026. They show a direction, not a rate. Judges were fresh Claude agents that saw pictures without being told which version was which.

## New screens

Each request was built once without `interface-design` and once with it. This was the version before the one here.

| Request | Judge one | Judge two |
|---|---|---|
| Expense approvals, in Sumi Earth | With the skill, clearly | With the skill, slightly |
| Parcel desk, in another design system | With the skill, strongly | With the skill, clearly |
| A resume, in Sumi Earth | Without it, slightly | Without it, slightly |

The skill was corrected after two earlier rounds on the same requests, which it did not win.

## Improving an existing page

Two cluttered pages, each improved once with the previous version of the skill and once with the one here. What counted as passing was fixed first.

| Page | Judge one | Judge two | Behaviour checks passed, of 18 (this version / previous) |
|---|---|---|---|
| Bakery packing room | This version, slightly | This version, slightly | 17 / 17 |
| Climbing gym bookings | This version, slightly | This version, slightly | 18 / 16 |

Two earlier drafts, tested on two other pages, did not pass and were dropped.

![The bakery page on a phone: before, with the previous version, and with this one](bakery-phone-compared.png)

## Known gaps

- On both bakery pages, double-clicking a dialog's Close or Cancel can press what is underneath.
- Not tested: Apple apps built with `interface-design`, Safari, a real phone, and a screen reader.

The businesses and people on these pages are invented.
