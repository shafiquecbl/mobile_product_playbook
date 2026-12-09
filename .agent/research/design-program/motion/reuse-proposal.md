# Motion reuse proposal

The owner accepted the revised twelve-group gallery, including the expanding card’s return. The owner approved these five APIs. They are implemented in the local package and exercised together on the gallery route `/motion/reusable`. Published version 1.0.1 predates this work.

## First delivery

Use an optional `package:soft_ui_flutter/motion.dart` entry point in the existing package. A developer can adopt one interaction on one screen with their current Material theme. Defaults follow the active theme and the platform reduced-motion setting. The caller supplies the content, selected state, stable item identity and business actions as applicable.

| Gallery group | Public surface | App usage and boundary |
|---|---|---|
| 1 · Press | `SoftPress` | Its builder supplies a widget states controller to a regular FilledButton or IconButton.filled. The SDK button owns activation, keyboard, focus and disabled semantics. The wrapper paints 2% compression and preserves the hit target. The approved trial uses 85 ms down and 135 ms up. |
| 2 · Selection | `SoftSwipePanels` | Supply an index, children and an index-change callback. A tap on the app’s tabs updates the index. A completed swipe asks the app to update the same index. An interrupted swipe can return to the current panel. |
| 3 · Reveal | `SoftReveal` | Supply an expanded flag and the menu rows or detail sections. One child gives an inline reveal. Several children enter in order and reverse from the current frame. Hidden actions stay out of hit testing, keyboard traversal and accessibility. The trigger remains a normal app control. |
| 4 · Navigation | `SoftExpandCard` | Supply a cover, title, optional category and a builder for the detail body. The component can render the same heading and cover in both endpoints, capture the tapped card’s bounds, open a route and manage an interrupted return. Use a stable Flutter key when placing the card in a changing list. The contract assumes the originating item is still present for a matched return. If it disappears, fall back to a normal dismissal. |
| 10 · Changing values | `SoftAnimatedValue` | Supply a target double and a builder. The builder receives one displayed value per frame. The app can bind a label and a gauge to it, including unit formatting. A new target takes over from the displayed value. |

### Call sites

These examples use the optional public API. Application callbacks, data and state in the snippets belong to the consuming screen.

```dart
import 'package:soft_ui_flutter/motion.dart';

// Existing button remains the action owner. onSave may be null.
SoftPress(
  builder: (context, states) => FilledButton(
    statesController: states,
    onPressed: onSave,
    child: const Text('Save'),
  ),
)

// Changing selectedDay from a tab or a swipe uses the same state.
SoftSwipePanels(
  index: selectedDay,
  onIndexChanged: (day) => setState(() => selectedDay = day),
  children: [todayPlan, tomorrowPlan, weekendPlan],
)

SoftReveal(
  expanded: showFilters,
  children: [subjectFilter, dateFilter],
)

SoftExpandCard(
  key: ValueKey(lesson.id),
  cover: Image.asset(lesson.coverAsset, fit: BoxFit.cover),
  title: lesson.title,
  category: lesson.subject,
  detailBuilder: (context) => LessonBody(lesson: lesson),
)

// Target and builder values use a 0–1 range in this app.
SoftAnimatedValue(
  value: completedFraction,
  builder: (context, shown) => Column(
    children: [
      Text('${(shown * 100).round()}%'),
      LinearProgressIndicator(value: shown),
    ],
  ),
)
```

### Owner review checklist · 5 December 2026

- [x] `SoftPress` — approved on the filled button and filled icon button.
- [x] `SoftSwipePanels` — approved for tab and swipe selection.
- [x] `SoftReveal` — approved for inline and staggered content.
- [x] `SoftExpandCard` — approved including the return handoff.
- [x] `SoftAnimatedValue` — approved for synchronized numerals and graphics.
- [x] `SoftAnimatedList` — approved after reviewing add, reorder, remove and undo.
- [x] `SoftAsyncContent` — approved after reviewing retained content, failed refresh and retry.
- [x] `SoftStreamingText` — approved after reviewing append, stop and reply replacement.

- [x] `SoftHoldToConfirm` — approved in the combined Trail planner preview.
- [x] `SoftHoldToRepeat` — approved in the combined Trail planner preview.
- [x] `SoftFavouriteTransfer` — approved in the combined Trail planner preview.

### Second and third delivery review criteria

The owner approved both combined previews. The following criteria guided those reviews.

| Suggested order | Caller supplies | Behavior to preserve in a second flow |
|---|---|---|
| `SoftAnimatedList<T>` | Items, a stable ID per item, a row builder and an optional reorder callback. The app owns the list and applies edits. | Compare a study queue with saved articles. Preserve row identity when deleting or reordering, including undo before the exit finishes. |
| `SoftAsyncContent<T>` | Latest successful data, loading/error state and builders for content, progress and failure. The app fetches, retries and ignores superseded requests. | Compare first load with refresh of visible content. A fast result skips the spinner. A failed refresh keeps the last result readable and offers the app’s retry action. |
| `SoftStreamingText` | Reply identity, accumulated text and streaming status. The app owns the stream and stop action. | Compare a tutor reply with a generated summary. Append only the incoming text, handle a replacement reply and respect a reader who scrolled back. Reduced motion shows the received text immediately. |
| Hold to confirm, hold to repeat | Separate confirmation and step callbacks. | Early release cancels confirmation. Releasing a repeated step stops immediately and commits no extra step. Preserve keyboard and accessible operation. |
| Favourite transfer | Source, destination and caller-owned saved state. | Try saving a photo and a product. Undo or removal of the target while moving must settle into the actual saved state. |

### Original gallery groups and their delivery choices

| Gallery group | Recommended form | Practical developer use |
|---|---|---|
| 1 · Deliberate hold and repeat | Third reusable delivery | Hold-to-confirm takes an onConfirmed callback and needs a keyboard and accessible activation path. Hold-to-repeat emits steps and stops at release, cancel or the app’s limit. Each has different activation semantics from ordinary press. |
| 5 · List changes | Second delivery | Supply keyed records, a row builder and an onReorder callback. Try insertion, removal during reorder, menu moves and undo in two lists before committing to the list API. |
| 6 · Scroll and adaptive layout | Documented sliver example | A reading screen supplies its scroll controller and section anchors. These drive reading progress and the wide-screen rail. Each app chooses its sections and layout breakpoints. |
| 7 · Sheets and keyboard | Native Material recipe | Open a modal sheet, connect its draggable scroll controller to the content and apply the keyboard inset. The screen saves or discards the draft. |
| 8 · Loading and recovery | Second delivery | Pass loading status, content and an error presentation. Delay the progress treatment on a fast request and retain valid content during refresh. The app owns fetching, cancellation and retry. |
| 9 · Notifications and undo | Recipe first | Use SnackBarAction for a single undo. For stacked notices, associate every action with its item ID and preserve the incoming/removing row animation. The app restores the correct record. |
| 10 · Streaming text | Second delivery | Pass updated text and reply identity. Append incoming words, handle replacement or stop, and preserve the reading position. The caller owns the stream. |
| 11 · Media and maps | Specialist recipe | Wrap the app’s image in a viewer, or drive its map camera. Re-target the displayed viewport and yield to the finger on contact. Zoom bounds and geographic behavior stay with the viewer. |
| 12 · Favourite and wind | Favourite travel is in the third reusable delivery. Wind stays an example | Use a tap point or source control and a keyed destination; unsaving cancels the flight. A product-specific ambient scene decides what to paint and when to pause. |

## Approval and verification

Approval covers the five names, their calling style and the optional package entry point. Before release, exercise each implementation in two different flows. In particular, compare a button with an icon button, a filter section with a menu, and a lesson card with a photo card. Check interruption, reduced motion, keyboard activation, focus return, hit targets and changing list identities where applicable. Time the tests around the handoff frame as well as the settled screen.

### Local integration verification

Flutter 3.50.1 passed package and gallery analysis, all 29 package tests and all 90 gallery tests. The reading plan tests exercised all five interactions together in light and dark modes. Focused checks covered reduced motion, interrupted reveals, value retargeting, RTL swipes, disabled buttons, gesture cancellation, disappearing source cards and the final return frame. The gallery release web build opened the combined route in Chrome. The iPhone 18 Pro simulator displayed the same reading plan in a debug build. The owner subsequently approved all five implementations after the combined review.

### Second delivery · developer usage

The package owns presentation. The consuming screen keeps item order, the last successful response and the reply stream. The Reading library preview uses local fixtures and simulated requests. Try the three interactions together at `/motion/library` or use the original queue, loading and live-data routes.

```dart
SoftAnimatedList<Article>(
  items: savedArticles,
  itemId: (article) => article.id,
  itemBuilder: (context, article, index) => ArticleTile(article: article),
  onReorder: reorderSavedArticle,
)

SoftAsyncContent<ReadingTip>(
  data: lastSuccessfulTip,
  isLoading: refreshing,
  error: refreshError,
  progressBuilder: (_, hasData) => Text(hasData ? 'Refreshing…' : 'Loading…'),
  errorBuilder: (_, error, hasData) => TextButton(
    onPressed: retry,
    child: const Text('Retry'),
  ),
  contentBuilder: (_, tip, feedback) => Column(
    children: [if (tip != null) TipCard(tip: tip), ?feedback],
  ),
)

SoftStreamingText(
  replyId: summary.id,
  text: summary.receivedText,
  isStreaming: summary.isReceiving,
)
```

**Verification · Flutter 3.50.1.** Both analyzers passed. All 43 package and 92 gallery tests passed, including the combined library flow in light and dark, restoring a row mid-exit, changing the model during drag, fast and failed refreshes, and interrupted or replaced replies. Chrome exercised save, remove, undo, failed refresh, retry and summary stop in the release web build. The iPhone 18 Pro simulator opened the combined route. The owner approved the three implementations.

### Third delivery · developer usage

The Trail planner (`/motion/trail-planner`) uses the same public APIs as the tap/hold and ambient groups. The screen owns the number of walkers, confirmed plan and favourites. The package owns gesture timing, interruption and the travelling heart.

```dart
SoftHoldToConfirm(
  label: 'Hold to confirm walk',
  holdingLabel: 'Keep holding…',
  onConfirmed: confirmPlan,
)

SoftHoldToRepeat(
  tooltip: 'Add a walker',
  icon: const Icon(Icons.add),
  onStep: atLimit ? null : addWalker,
)

// Attach favouritesKey to the destination control and retain it in State.
SoftFavouriteTransfer(
  saved: saved,
  destinationKey: favouritesKey,
  builder: (_, flyFrom) => IconButton(
    icon: Icon(saved ? Icons.favorite : Icons.favorite_border),
    onPressed: () {
      setState(() => saved = !saved);
      if (saved) flyFrom();
    },
  ),
)
```

**Verification · Flutter 3.50.1.** All 63 package tests and 94 gallery tests passed, with clean analysis. Both appearance modes exercised the complete planner. Chrome release playback verified saving/removing, quantity tap and repeat, early pointer release, full hold and edit. The iPhone 18 Pro simulator opened the same review route. The owner approved all three implementations on 5 December 2026.

## Flutter Way API review · 5 December 2026

The owner approved the first five public API proposals. The first batch runs in the [carousel workshop](http://127.0.0.1:8374/#/motion/flutter-way/carousel). The existing eleven approvals above cover earlier implementations.

| Interaction | API decision | Implementation review |
|---|---|---|
| SoftPageIndicator | Approved | Owner approved both dot styles and swipe tracking in the carousel workshop |
| SoftCarousel | Approved, including the optional parallax child | Owner approved swipe and infinite looping in the carousel workshop |
| SoftDragPanel | Approved | Owner approved panel drag, expand and collapse in Offline trail pack |
| SoftShimmerHint | Approved | Owner approved the directional hint on file-size reveal in Offline trail pack |
| SoftActionFeedback | Approved | Owner approved save, failure and retry in Offline trail pack |
| SoftArchiveTransition | Optional | Deferred |

**Combined preview.** Open [Offline trail pack](http://127.0.0.1:8374/#/motion/flutter-way/trail-pack). Drag the contents handle up or use its expand button. Tap Show file sizes to replay the directional shimmer, change the file selection and enable Fail next save. The first save shows pending then retry. Retrying succeeds with the same selection. Results are local demo state.

Each interaction also runs through its public API in the original [Task sheet](http://127.0.0.1:8374/#/motion/flutter-way/drag), [Smart home](http://127.0.0.1:8374/#/motion/flutter-way/smart-home) or [Field journal](http://127.0.0.1:8374/#/motion/flutter-way/editor) study.

**Verification · Flutter 3.50.1.** All 96 package tests and 113 gallery tests passed. Both analyzers passed. Light and dark widget tests exercised drag, file selection, failure, retry and selection retention after collapse. Chrome exercised expand, size reveal, simulated failure, retry and collapse in the release web build. The combined preview also opened on the iPhone 18 Pro simulator.

### Physical Android review · 5 December 2026

The local gallery release APK is version 0.1.0+1, arm64-v8a, SHA-256 `e47cc437486d924245a2403278be5d407581d076879fbc17081823c8a83bfca9`. The build and APK signature verification passed. Fourteen gallery widget tests and six drag panel package tests passed in this preflight.

Wireless ADB pairing succeeded. The release APK installed on a physical Samsung SM-G998B running Android 15 at 1080 × 2400. The handset used three-button Android navigation. The return test exercised the gallery’s edge gesture. The [subsequent Samsung review](android-accessibility-review.md) covers TalkBack and system predictive back on the updated build. Lower-end device performance is pending hardware.

| Preview | Observed on the handset |
|---|---|
| Screen transitions | Short left-edge swipe kept the detail open. Full swipe returned to the originating card and showed its visited marker. Repeated with Highland pass after letting list momentum settle. Compare [before opening](samsung-review/stable-pre-tap-small.png), [canceled back](samsung-review/stable-cancel-small.png) and [settled return](samsung-review/stable-return-small.png). The card retained its position. |
| Carousel workshop | Swiped the postcard deck from [Evening hills, 3 of 3](samsung-review/deck-last-small.png) to [Coastal path, 1 of 3](samsung-review/deck-first-small.png) and back to Evening hills. Caption, photo, thumbnail and dot agreed at both ends. |
| Task sheet | Selected a packing task, dragged the handle closed and reopened it. The selection persisted. In landscape the expanded body scrolled independently. The [scrolled row](samsung-review/wide-scrolled-small.png) reappeared [at the same offset](samsung-review/wide-restore-small.png) after collapsing and expanding. Restored the original portrait rotation lock and left the gallery index open. |

**Frame pacing sample.** The gallery SurfaceView’s SurfaceFlinger presentation timestamps at a reported 120 Hz gave the following intervals for one warm gesture per interaction. Calculations exclude the idle gap before the first new frame. These are physical presentation intervals, not touch latency or a lower-end device benchmark.

| Gesture | Sample intervals | Median | 95th percentile | Longest |
|---|---:|---:|---:|---:|
| [Card edge return](samsung-review/card-edge-return.csv) | 81 | 8.30 ms | 8.50 ms | 16.64 ms |
| [Carousel loop](samsung-review/carousel-loop.csv) | 123 | 8.31 ms | 8.45 ms | 9.38 ms |
| [Panel collapse](samsung-review/panel-collapse.csv) | 41 | 8.32 ms | 8.38 ms | 8.39 ms |
