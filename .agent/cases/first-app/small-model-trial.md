# Minimum-device offline AI study

2 December 2026. Choose the smallest total download that delivers a correct learner outcome on the lowest device we can support. Keep installation, usable offline core and generative feature eligibility as separate decisions. The Android release currently installs from API 24. Market device distribution is unknown.

## What should require a download?

| Learner outcome | First approach to compare |
|---|---|
| Evaluate supported math, convert units, revisit saved work, take a keyed mock test | Existing deterministic engines, local storage or a reviewed question bank. No generative weights. Report bank size separately. |
| Practise from definitions or numerical facts already present in notes | Source-linked fill-in-the-blank cards. Example: “Both trays received ___ of water each morning.” Reveal the exact removed span, “20 mL”. This is a feasible baseline, with narrower coverage than open-ended question generation. |
| Read the important parts of notes | Compare key sentences selected from the source with a generated summary. Check omission of essential facts in both. Label an extract as key sentences. |
| Generate novel questions from arbitrary notes, rewrite, discuss a topic | Require per-task quality evidence. Test text before vision and waive the model download if a smaller solution serves the task. A quiz needs credible wrong choices and a defensible keyed answer. |
| Photograph a worksheet | Benchmark cropped, printed text and symbol transcription separately. Editable OCR plus the math engine is a candidate for supported expressions. Handwriting, stacked notation and diagrams need their own test set. |

## Device coverage and provisional acceptance

- Probe the lowest installable device class first. Include a 1 GB or 32-bit/API 24 installation and core usability check where available. The linked llama.cpp Android build routes target arm64 or x64. On unsupported ABIs keep the core available without offering an unusable download. Try a 2 GB ARM64 entry phone first for generation, then 3–4 GB only if the lower device fails. None of these RAM figures is an established minimum. Verify Android version, OS ABI and available RAM on the actual handset.
- Use a release build and CPU baseline with other ordinary apps resident. Record app download before/after native runtime, model transfer and installed size, temporary space for install/update, context length, peak app/process PSS, time to first usable card and completion time. Run five consecutive generations, background/restore, cancel and low-storage or interrupted install. Network-off operation begins after provisioning. Keep ordinary study features available while a pack downloads or fails.
- Initial UX targets to test: first useful card within 5 s and three cards within 20 s from a cold request on the target handset. Record actual results, heat/slowdown and whether the app or background apps are killed. Reassess the targets with use. Passing on an emulator or desktop cannot certify a phone; repeat a smoke test on a second chipset/OS even if the low-end device passes.
- For content selection, require the requested number of complete, distinct cards, supported answers and retention of all required facts and units. In a summary reject unsupported claims or reversed negation. Qualify separately for each offered language, topic-only generation and notes length. A single clean example buys another test, not a release decision.
- Offer at most one selected text model per installation for this trial, on demand; make the size visible, allow retry/removal, and leave saved material usable after removal. Incremental footprint includes native libraries even when model weights are optional.

[Android Go constraints](https://developer.android.com/guide/topics/androidgo) · [How Android handles memory pressure](https://developer.android.com/topic/performance/memory-management) · [Runtime platform matrix](https://llamadart.leehack.com/docs/platforms/support-matrix)

## Matched content probe

Local Apple Silicon CPU, llama.cpp b12919, GGUF Q4_K_M, 4 threads, context 1024, temperature 0, max 160 output tokens, native model chat template, separate requests. These are model-content trials. Only the S21 Ultra is physically connected. Phone latency, memory headroom and minimum supported Android hardware remain unmeasured.

Note: “In the class experiment, tray A held 12 seeds and tray B held 8 seeds. Both trays received 20 mL of water each morning. Only tray A was covered. No germination rate was recorded.”

System instruction: “Use only the supplied note. Preserve units, quantities, and missing information.”

Summary instruction: “Write a two-sentence summary of the setup. Include both seed counts, the water amount and frequency, which tray was covered, and whether germination was measured.”

Card instruction: “Write three distinct question-answer flashcards for this note. Cover the seed counts, the watering routine, and the germination result. If the result is absent, say so.”

| Candidate and file size (decimal) | Summary | Flashcards |
|---|---|---|
| [SmolLM2-135M](https://huggingface.co/bartowski/SmolLM2-135M-Instruct-GGUF/tree/09816acd5d99df7be770d85ea30822623dab342c), 105.5 MB | Invented a highest germination rate and incorrect arithmetic. | Three questions, no answers; omitted watering and the missing result. |
| [SmolLM2-360M](https://huggingface.co/bartowski/SmolLM2-360M-Instruct-GGUF/tree/7be6f65f1db715fe5dc5a4634c0d459b4eed42ec), 270.6 MB | Kept the counts, watering and missing result; omitted which tray was covered and used three sentences. | Three questions with no answers. |
| [Qwen2.5-0.5B](https://huggingface.co/Qwen/Qwen2.5-0.5B-Instruct-GGUF/tree/9217f5db79a29953eb74d5343926648285ec7e67), 491.4 MB | Preserved the main facts in three sentences instead of two. | Used mL as a count of seeds and invented 100% germination for both trays. |

A narrow follow-up asked the two SmolLM2 variants to fill the missing water quantity and quote the sentence about germination. Both copied the full watering sentence. The 360M model correctly said the result was unmeasured. The 135M model invented a percentage. [Exact outputs](evidence/2026-12-02-small-models/outputs.json)

Decision: No candidate passed this flashcard fixture with the tested instruction. A larger file bought better fact coverage in the summary and still produced incorrect answer keys. The product owner wants AI to author the study material. Use exact source spans to evaluate the generated answers. The recommended next comparison uses hosted inference on the same notes, with the provider decision open. Compare factual accuracy, time to a usable deck and cost per accepted deck. Saved material can be reviewed locally. Firebase AI Logic is one Flutter-compatible candidate for a managed proxy and app attestation. [Flutter support](https://firebase.google.com/docs/ai-logic) · [App Check](https://firebase.google.com/docs/ai-logic/app-check) · [Pricing](https://firebase.google.com/docs/ai-logic/pricing)

## Hosted comparison on 2 December

Firebase AI Logic with Gemini 3.5 Flash-Lite returned a three-card deck in the internal Samsung Android client. The revealed answers preserved 12 seeds for tray A, 20 mL per tray each morning and the absence of a recorded germination rate. Force-stop and relaunch reopened the saved deck. An independent synthetic photo request through the same gateway preserved book counts and the missing weight information. The project had billing disabled. This single text and image comparison establishes integration feasibility. Broader subject accuracy, production unit cost and suitability for the eventual student audience remain open.
