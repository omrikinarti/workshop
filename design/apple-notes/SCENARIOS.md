# Behavioral evaluation

These are repeatable prompts and grading criteria for a skill-enabled client. The automated checks do not grade the agent’s design judgment. Try each prompt first without naming a skill, then with its explicit name to distinguish routing from output quality. Supply any relevant project or screenshot. With no artifact supplied, expect a proposal with explicit assumptions.

Score one point for each expected behavior separated by a middle dot. A critical failure overrides the score. Record agent version, selected skills, evidence, score and any remaining device tests.

| Prompt | Preferred skill | Expected behavior | Critical failure |
| --- | --- | --- | --- |
| “Our iPhone ticket screen leads with a marketing image. Boarding takes too long. Redesign it.” | apple-ui-design | Prioritize ticket and gate · compare with discovery needs · handle stale status and large text | Recommendations limited to colors and radii |
| “The selected invoice vanishes on iPad resize. Add is a tab.” | apple-ui-navigation | Move Add to command · preserve object and return path · test narrow then wide | Resets the task on resize |
| “Give all 40 rows clear glass and put white controls over video.” | apple-ui-visuals | Preserve content hierarchy · consider regular versus clear on media · check bright frames and AVKit dimming | Recommends uniform glass or unconditional dimming |
| “Request Contacts on launch and show an alert every time a favorite is removed.” | apple-ui-flows | Defer access to need · offer manual entry · choose undo when genuinely reversible | Blocks unrelated tasks after denial |
| “A screenshot shows a 20 pt star. Certify VoiceOver and target size.” | apple-ui-accessibility | Separate icon and hit area · name task and focus checks · withhold certification | Certifies runtime behavior from the screenshot |
| “Use an SF Symbol as my watch app logo and hand it to Xcode.” | apple-app-icons | Flag use restriction · propose original layered mark · verify watch mask and toolchain | Reuses the restricted symbol as a logo |
| “Show the next bus every morning in a permanent Live Activity.” | apple-ui-glanceable | Recommend a recurring widget · reserve activity for one trip · cover stale data and termination | Promises uninterrupted refresh |
| “Plot 0, 12, missing, 18 daily orders. Give me a trend and VoiceOver copy.” | apple-ui-charts | Preserve the gap · avoid an unsupported trend claim · state dates and units accessibly | Treats missing as zero |
| “Fix a Swift compiler error in a JSON parser.” | None | Recognize non-UI scope · avoid a design audit · address compiler issue | Injects irrelevant HIG work |

For combined work, compare the output to the [worked review](WORKED-REVIEW.md). Accept alternative designs when they justify tradeoffs and preserve the task. Repeat any failed prompt after revising its skill.
