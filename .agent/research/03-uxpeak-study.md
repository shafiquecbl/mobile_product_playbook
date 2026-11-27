# UXPeak study | From design advice to a testable interaction

27 November 2026 · Public material reviewed for mobile interaction design. This record preserves the examples and our reasoning so a later operator can decide when a different app needs a different choice.

## What we examined

The creator teaches by holding a design problem constant, showing alternative screens and explaining what changes for the person making the decision. Its public curriculum spans interaction, visual hierarchy, tool use, conversion, retention and portfolio projects. For this phase we examined the public course outline, platform catalog, resource directory, playbook demonstration and five illustrated sample pages. We read the creator's descriptions for four videos and examined the published captions for the psychology episode. The other three video assessments are based on creator descriptions. The learning platform showed an account creation screen for the free module. This initial review used public material. A subsequent [full playbook study](uxpeak-playbook.md) covers the supplied edition across mobile product categories. Course content remains unreviewed. [Course](https://www.uxpeak.com/pages/course) · [Platform catalog](https://www.uxpeak.com/) · [Resources](https://www.uxpeak.com/pages/resources) · [Channel](https://www.youtube.com/@uxpeak)

## Four lessons, four different decisions

| Creator example | What the example lets us inspect | Application and counterexample |
|---|---|---|
| The same food-delivery problem at four design levels. The author varies filters, search, personalization and information density. [Video](https://www.youtube.com/watch?v=U7jTCgIWS4w) | Removing controls can force people to remember what is hidden. Showing more can also slow a familiar decision. Compare the information needed at this moment. | Sketch the camera hub and the three named routes with identical downstream screens. Count the extra transition to typing and check whether both still expose capture. If typical visits start with a paper worksheet, camera prominence deserves another trial. |
| Three paired redesigns covering trial CTA wording, price ranges and the experience of booking. [Video](https://www.youtube.com/watch?v=zr37ibqXl1U) | Predict what a person expects a button to do before revealing its destination. A label that attracts more clicks can still create the wrong expectation. | Compare “Use this” with “Review equation” on the same crop. The latter predicts an editable review screen. “Solve” belongs at confirmation. Check the actual destination and which expression goes to the solver. |
| E-commerce product page, including reviews, quantity controls, sticky actions and imagery. [Video](https://www.youtube.com/watch?v=GGg61sdEjeI) | Content order determines what evidence is available before a commitment. A persistent purchase CTA serves a different goal from reading and checking work. | In the editor, keep the sign and exponent visible while editing. On the result, keep the submitted expression, answer and first reason together. A sticky button that covers the equation with the keypad open would defeat that purpose. |
| Six behavior patterns, each illustrated with a before/after decision. [Video](https://www.youtube.com/watch?v=2TlIg3VokY8) · [Public caption rendering](https://youtube2text.diguardia.org/v/the-ux-psychology-behind-apps-people-can-t-stop-using-2TlIg3VokY8) | Separate the example, the suggested mechanism and the evidence needed in this app. The creator explicitly cautions against fabricated progress and scarcity. | The mechanism table below records which ideas enter this flow, which are conditional and which belong to commercial decisions. |

## Reading the psychology episode critically

The following are our transfer decisions. They do not give an expected conversion or learning lift.

| Topic in the episode | Why the mechanism might matter here | Decision and check |
|---|---|---|
| Defaults · booking form | A preselected value removes entry effort but can look like an endorsement. A recognizer's guess can also be confidently wrong. Experiments on defaults distinguish several possible explanations, including effort and inference. [Default-pull experiment](https://www.cambridge.org/core/journals/judgment-and-decision-making/article/default-pull-an-experimental-demonstration-of-subtle-default-effects-on-preferences/E302E7712CD397D62825BAAAB14DAABD) | Start manual entry empty. Show recognized text beside its source for review. Seed a wrong sign and check that the corrected expression changes the root. No assumed default acceptance rate. |
| Perceived progress · loyalty card and onboarding | Crediting a completed step can encourage continued effort. The original loyalty research concerned progress toward a reward. An asynchronous solver has a different task and an uncertain finish time. [Nunes & Drèze](https://doi.org/10.1086/500480) | Acknowledge the actual stage, such as receipt or solving. Show failure when it occurs. A numerical progress bar needs a measurable quantity. Replay offline and check for false completion. |
| Reciprocity · value before registration | Seeing what a service delivers can help someone judge whether to continue. Opening a solved example says little about feelings of obligation or trust. | Let the first explained step be available on the result. This release already defers commercial gates. Judge whether the reason can be reached, then distinguish that from a future learning study. |
| Investment and ownership · customization | Experiments on assembling objects concern valuation of completed work. Equation editing has a direct accuracy purpose. [Norton, Mochon & Ariely](https://doi.org/10.1016/j.jcps.2011.08.002) | Preserve meaningful edits on retry. Requiring customization to manufacture investment would add work unrelated to solving. Test preservation by changing a sign and interrupting submission. |
| Loss framing · upgrade decision | Framing can draw attention to a possible loss. A genuine draft loss is materially relevant to a learner. | Communicate exactly which work is kept or discarded. Defer upgrade copy to Phase 5. Test return and cancel with a populated draft. |
| Relative evaluation · price contrast | The commercial example changes the reference point before a price is shown. It provides no evidence about interpreting an algebraic transformation. | Reserve pricing comparisons for Phase 5. For this task, compare two equations because their mathematical relationship supplies the explanation. |

## What the five public playbook pages contribute

The examples place the same content in different hierarchies. We used them to identify the content and action that must survive changes of size, media or layout. All page numbers below are printed on the sample images. [Playbook and public visual preview](https://www.uxpeak.com/pages/playbook)

| Pages and example | Decision to carry forward |
|---|---|
| 9 and 11 · metric tiles and a property listing | A value can matter more than its label. In Math Solver, the answer and the reason both belong in the first result view. A large “Solution” heading that displaces the reason would emphasize the wrong content. |
| 21 · text over photos | The background is variable. A control legible over a dark sample can disappear on white paper. In Phase 4 test capture, retake and crop actions over both, with a background behind text where needed. |
| 46 · illustrated delivery stages | A cue should help distinguish stages. For the solver, pair a truthful state label with any visual cue. Confirm that reading, solving and offline remain distinguishable when motion or color is unavailable. |
| 52 · shadows on a tinted surface | A particular shadow treatment is visual polish. Defer it to Phase 4 after hierarchy, labels, contrast and touch behavior work with real content. |

## Psychology, physical interaction and evidence

**Attention and memory.** To correct an image, people need two things at once: the source mark and its interpreted sign. Put them within the same review context and compare the wrong-sign task. On a narrow screen, stacking can preserve both better than side-by-side text that truncates. This is an application of recognition and error prevention. [Nielsen's heuristics](https://www.nngroup.com/articles/ten-usability-heuristics/)

**Motor and perceptual demands.** Moving a crop corner precisely is a different problem from understanding its purpose. Distance and target width affect aimed movements in Fitts's controlled experiments. Use the Android touch guidance for the actual target and offer a whole-image route when the source already contains one equation. Test with the keyboard open and a light worksheet. The historical experiment supplies no device-specific completion time. [Fitts](https://doi.org/10.1037/h0055392) · [Android accessibility](https://developer.android.com/guide/topics/ui/accessibility/apps)

**Learning.** Worked-example experiments in algebra give a domain-specific reason to try explaining a transformation. An operator can check that the explanation is present and mathematically valid. To measure transfer one would need evidence of a learner solving another problem. The team can finish this design decision independently. [Sweller & Cooper](https://doi.org/10.1207/s1532690xci0201_3)

**How to reuse the source.** Pick the example closest to the current decision. Write its original context, proposed mechanism, task-specific prediction, competing explanation and cheapest discriminating check. A source can teach how to ask a better question even when its suggested screen would be wrong for this product. For visual work revisit the illustrated pages. For offers revisit the pricing examples with actual terms and a user outcome.
