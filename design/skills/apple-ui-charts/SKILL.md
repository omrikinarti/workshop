---
name: apple-ui-charts
description: "Design or audit Apple app charts, dashboard data views, time series, Swift Charts interactions and accessible data summaries. Use when choosing marks, axis ranges, series labels, drill-down or nonvisual equivalents."
---

# Design a chart around a question

Ask what comparison or decision the data should support. Inspect the actual data shape, units, dates, aggregation, missing values and range. Label invented examples. If someone needs one current value, show it directly. For exact lookup or comparison across many attributes consider a table. Use a chart for patterns, ranges or relationships.

## Specify the encoding

1. Write a plain-language takeaway supported by the data. Provide a title, time span, units and any material qualification. Distinguish estimates from measurements and incomplete periods from finished ones.
2. Choose marks. Use bars for discrete counts or categories, a line for a meaningful continuous trend, a range for intervals and points for individual observations. Check whether connecting sparse points implies knowledge between samples. Break the line across missing intervals where interpolation would mislead.
3. Choose the scale deliberately. Use a meaningful fixed domain for bounded measures like 0–100% battery. Allow variable upper bounds for unbounded counts. Keep a zero baseline when length represents quantity. Make any narrowed line-chart domain explicit. Compare related charts at the same scale when relative height matters. Label endpoints and enough intermediate ticks to estimate values at the actual display size.
4. Establish series identity in grayscale first. Add direct labels, different symbols or stroke styles and a consistent order. Use color to reinforce identity and emphasis. Check cultural interpretations of gain and loss. Avoid giving a series accidental priority by visual weight.
5. Show the main answer before interaction. For precise values, make the whole relevant interval selectable when individual marks are tiny. Provide an alternative to scrubbing and avoid capturing ordinary vertical scroll. Put the selected date, series and value somewhere the hand won't cover. Preserve context on return.
6. Expose a chart summary, labeled axes and navigable data. Give the context first, such as “Tuesday, 12 boardings”. Keep the unit clear. Avoid announcing decorative gridlines. Offer a table for exact lookup. Verify VoiceOver traversal follows meaningful order and test audio graphs where supported.

## Stress the interpretation

Test zeros, missing data, one point, outliers, tied values, negative values where possible, a different time range, long localized labels, increased contrast and the smallest window. Compare the displayed summary, selected values and accessible output against the same source records. Mark untested behavior explicitly.

[Boardings.swift](examples/Boardings.swift) draws the example below in Swift Charts, with a [picture](examples/boardings.png).

**Worked example** — Daily boardings are Monday 0, Tuesday 12, Wednesday unavailable and Thursday 18. Use three measured days, a labeled gap on Wednesday and a visible zero on Monday. Summarize as “30 boardings across 3 reported days”. Do not divide by four or imply a steady rise through Wednesday. A selectable Wednesday should say “Wednesday, no report”. When width is scarce, reduce tick density before removing access to individual days.

Return the question, proposed chart or implementation, scale rationale, sample spoken output, empty and partial states and verification results. See [axis decisions](https://developer.apple.com/videos/play/wwdc2022/110340/?time=512), [spoken labels](https://developer.apple.com/videos/play/wwdc2022/110340/?time=1051) and [series differentiation](https://developer.apple.com/videos/play/wwdc2022/110340/?time=1230).

## Apple guidance

[charting data](https://developer.apple.com/design/human-interface-guidelines/charting-data) · [charts](https://developer.apple.com/design/human-interface-guidelines/charts) · [accessibility](https://developer.apple.com/design/human-interface-guidelines/accessibility) · [voiceover](https://developer.apple.com/design/human-interface-guidelines/voiceover) · [color](https://developer.apple.com/design/human-interface-guidelines/color)
