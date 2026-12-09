# Mobile motion on Dribbble

Reviewed 3 December 2026. Seventeen qualifying mobile app shots were selected from two pages of the public [App Animation tag](https://dribbble.com/tags/app-animation). The author and source link beside each observation refer to the original shot. The sample includes two different Seekprotocol flows. Several shots come from the same studios. Use the findings as patterns to investigate on another product.

## Evidence

Opened the actual listing in Chrome and followed each selected public large MP4 preview. Decoded eight time-ordered frames per qualifying clip, at 1.5, 14, 28, 42, 56, 70, 84 and 97.5 percent of its last frame. Reviewed 136 sampled frames across the 17 records. Rounded times below refer to those preview files. The [source manifest](dribbble-motion-manifest.tsv) records exact shot URLs, credits, preview URLs, duration, eight timestamps, dimensions and media hashes. To reproduce, fetch the linked preview, verify its SHA-256 and seek to the listed times. Identical times on a revised cut may show a different state.

The review inspected visible changes between sampled frames. Exact easing, input latency, whether a human touched the screen and compliance with reduced-motion or accessibility settings require a working prototype. A film zoom, a spinning handset or an agency outro belongs to the presentation. Keep those moments distinct from UI behavior. Four additional decoded previews were omitted from the count: two standalone 3D card/splash loops, a strip of finance components, and a telemedicine device montage dominated by camera staging.

## Transferable findings

| Design question | What the examples show | What to try in a product |
|---|---|---|
| Which object stays put? | The quiz uses the center card for motion and holds the page chrome steady. The VPN's timer and connection state occupy a consistent region while its globe changes. | Name the stable landmark and the changing object before animating. Test the next tap while the first transition is still running. |
| Is the animation communicating a value? | Seekprotocol pairs an animated loading object with a progress bar. The plant UI animates a number over a chart. The streaming app uses a percentage followed by a checked completion state. | Bind determinate motion to actual progress. Contrast a short wait, a long wait, failure and completion. Make each state readable when time-based motion is disabled. |
| Can the person return to the exact item? | The shopping and fitness examples carry artwork from discovery into detail. The smart-home sheet leaves the originating panel visible. | Preserve the item identifier, selected value and scroll offset. Dismiss midway, return and verify the same row still has focus. |
| Where does visual personality live? | The ticket app borrows a paper ticket's geometry and poster type. The mental-health app uses line illustration. The smart-home app relies on dark instrument panels. All can use a rounded button. | Compare different typography, imagery, density and composition while holding task and content constant. Choose button geometry after the overall direction. |
| What does static imagery fail to reveal? | The game character visibly changes after an equipment choice. The quiz illustrates succession through partly overlapping cards. A product-reel camera move can make a static screen appear active. | Recreate the meaningful relationship with the camera fixed. Tap, reverse and select again. Keep or remove decorative motion based on the repeated experience. |

## Three transitions inspected at 10 samples per second

Cropped to the handset and sampled consecutive 0.10-second positions in each preview. This adds 65 samples across three windows to the broad review. The timestamps are observations at that sampling interval. Exact event onset, easing, haptic output, gesture ownership and runtime latency require other evidence.

| Source and sampled window | Sequence visible in the phone | What this changes in the implementation brief |
|---|---|---|
| [Quiz cards](https://dribbble.com/shots/27445267-Mobile-Learning-App-UI-with-Animated-Quiz-Cards) · 1.10–1.90s, 9 samples | At 1.40s the astronaut card fills the slot. At 1.50s it is crossing the left side with the pale robot card exposed on the right. At 1.60s both cards' lower action circles are visible at once. By 1.80s the new title and action sit under the new picture. The course header, filter row and bottom destinations keep their positions relative to the phone. | Translate the complete item, including its caption and action, within the deck. Keep global navigation anchored. Test tapping while both visible action circles are present and define which item receives the action. |
| [Smart-home schedule sheet](https://dribbble.com/shots/27295104-Smart-Home-Control-App) · 15.80–18.40s, 27 samples | While the brightness value changes, adjacent controls remain in place. A tap cue appears at the end-time field around 17.30s. At 17.60s the panel is darkened and still identifiable. By 17.70s the sheet's upper edge and AM/PM control enter from below. At 17.80s the time is readable; the bottom Save control becomes fully visible by 17.90s. | Anchor the transition to the selected field, preserve underlying values and make the sheet's action reachable after opening. In the real app, verify focus restoration on cancel and immediate keyboard or assistive access. |
| [Finly expense submission](https://dribbble.com/shots/26140256-Finly-Add-Expense-UI-Animation-Potential) · 12.00–14.80s, 29 samples | The expense form remains visible through 13.30s. A touch cue is over its black action at 13.40–13.50s. By 13.80s a white sheet occupies the lower phone. A lime mark is visible at 13.90s, the success label at 14.00s, and the black lower action by 14.10s. The original form title and fields remain behind the sheet. | Show one semantic confirmation even when the panel, glyph and label enter in stages. Gate the confirmed state on the operation result. Verify failure and retry with the same submitted values. |

## Original transfer prototype

The [Fieldcopy browser study](motion/transfer/index.html) applies three of these observations to a local audio-file copy. Compare Baseline with Refined, interrupt the copy and resume or cancel. [Implementation choices and phone verification](motion/transfer/README.md)

## Seventeen inspected shots

Each entry gives sampled observations followed by a proposed design check. The observations reflect the preview. The checks are our own.

### 01 · AI Document Scanner App - Smart Editing Assistant

**Pastel assistant on a single canvas.** 0.20s shows a listening orb above a live text line. By 4.20s the same canvas contains a chat and two document choices. At 6.33s a voice-message strip and answer join the conversation. The ending returns to listening. [Nixtio on Dribbble](https://dribbble.com/shots/26670688-AI-Document-Scanner-App-Smart-Editing-Assistant)

**Transfer** → Try preserving recording, transcription and result as recognizable stages. Replace the orb with a still status when motion is reduced, and retain a legible transcript after completion.

### 02 · Argus VPN 3D animation mobile app design

**Luminous object with a stable action.** At 1.67s the country and country choices surround a globe and circular control. At 5.03s a camera move enlarges the same control. By 6.73s a session timer is readable above the globe and continues through 11.70s. [ALEX BENDER for FANCY on Dribbble](https://dribbble.com/shots/25371287-Argus-VPN-3D-animation-mobile-app-design)

**Transfer** → Separate the in-app status change from the film zoom. Test connecting with the globe held still. The country, connection state and advancing timer should remain sufficient.

### 03 · Seekprotocol onboarding Mobile app design 3D animation

**Expressive onboarding, dense utility home.** At 0.17s a dark magenta geometric scene sits above sign-in actions. At 3.37s the surface holds a balance, shortcuts and an event card. At 8.40s a filmed close-up shows a challenges screen with small reward tiles. [ALEX BENDER for FANCY on Dribbble](https://dribbble.com/shots/26456313-Seekprotocol-onboarding-Mobile-app-design-3D-animation)

**Transfer** → A shared accent can carry identity from a sparse entrance into a denser task. Sign-in mechanics are absent. Design loading, failure and a neutral exit independently.

### 04 · Mobile Learning App UI with Animated Quiz Cards

**Animated card deck under fixed navigation.** At 0.07s a quiz card fills the center. At 1.47s an astronaut card and its successor overlap horizontally. At 2.97s a bee card occupies the center while the prior edge remains visible. The header and bottom navigation keep their positions. [Nixtio on Dribbble](https://dribbble.com/shots/27445267-Mobile-Learning-App-UI-with-Animated-Quiz-Cards)

**Transfer** → Give adjacent content a visible edge while keeping the Home shell stable. Test fast reversal and confirm the title, accessible selection and launch target agree on the settled card.

### 05 · Kraving cards mobile app design 3D animation

**Vertical catalog of graphic cards.** At 0.27s a pink approval card sits beneath the heading. At 2.50s the following card enters beneath it. A suitcase at 7.53s, a sofa at 10.03s and a ring at 12.57s repeat the image, title and amount pattern. [ALEX BENDER for FANCY on Dribbble](https://dribbble.com/shots/27357082-Kraving-cards-mobile-app-design-3D-animation)

**Transfer** → Keep each amount and action attached to its own card while scrolling. Large art can distinguish categories if the label and terms remain legible across every background.

### 06 · Adventure Game App UI with Chat

**Illustrated world, utility inventory and chat.** The character changes from a desert outfit at 0.23s to a forest outfit at 2.47s while the item grid stays put. At 4.93s the character expands into the main view. Chat bubbles and a media tray subsequently fill the chat screen at 9.87–14.83s. [Nixtio on Dribbble](https://dribbble.com/shots/27492235-Adventure-Game-App-UI-with-Chat)

**Transfer** → The character is a useful preview of a selected item. Separate equipping an item from opening chat. Preserve the user's equipment and scroll position when returning.

### 07 · Ai app design

**Luminous translucent art with a quiet composer.** The reel opens on three screens. At 2.15s a single welcome page appears. Prompt suggestions and a bottom composer are visible at 8.65s. At 10.82s the presentation highlights the prompt, and at 12.98s it shows a generated object. [lazy kar for LazyInterface UI UX Team on Dribbble](https://dribbble.com/shots/25267869-Ai-app-design)

**Transfer** → Keep the editable prompt connected to its result. Pale gradient surfaces and reveal timing need independent readability and cancellation tests. The studio zoom is presentation motion.

### 08 · Seekprotocol Mobile App design upating 3D Animation icons

**Ambient animation and measurable progress.** At 0.13s a glowing object sits above the word Updating and a short bar. At 3.73s the orb changes position as the bar fills. At 8.73s the animation continues with a longer bar. A completed update is outside the clip. [ALEX BENDER for FANCY on Dribbble](https://dribbble.com/shots/26484533-Seekprotocol-Mobile-App-design-upating-3D-Animation-icons)

**Transfer** → An ambient visual can express ongoing activity while a separate progress indicator conveys actual work. Only use determinate fill when a real operation supplies progress.

### 09 · HireOn — Mobile App 3D Animation | Potential

**Restrained cards in a staged dashboard sequence.** At 2.10s the phone shows a recruiting dashboard with summary numbers. At 6.30s the dashboard presents the candidate pipeline and tall metrics. By 8.40s candidate rows with avatars occupy the phone. After 10.50s the film transitions to the studio mark. [Potential(포텐셜) on Dribbble](https://dribbble.com/shots/26290037-HireOn-Mobile-App-3D-Animation-Potential)

**Transfer** → Keep summary-to-detail relationships recognizable through hierarchy and restrained accent reuse. Show the real navigation trigger and Back behavior in a product prototype.

### 10 · Ai mental health app design

**Line-art home and minimal session player.** At 2.07s a sparse onboarding screen uses a hand-drawn figure. At 8.27s the home contains mood faces and illustrated session cards. At 12.40s a session shows a breathing orb, description and a play control. At 14.38s the pause control is visible. [lazy kar for LazyInterface UI UX Team on Dribbble](https://dribbble.com/shots/25234933-Ai-mental-health-app-design)

**Transfer** → Art can carry a friendly voice across very different screen densities. Keep playback state labeled and the pause control reachable throughout the breathing effect.

### 11 · Smart Home Control App

**Dark instrument panels and contextual sheet.** The feature grid is visible at 6.13s. The climate detail at 9.20s gives temperature the largest type. At 15.37s the light detail uses hue and brightness controls. At 18.43s a schedule sheet is in front of the darkened panel. [Emote Agency on Dribbble](https://dribbble.com/shots/27295104-Smart-Home-Control-App)

**Transfer** → Choose the representation by the value being changed. When opening precise time entry, leave enough of the originating control visible and restore its focus after dismissal.

### 12 · AI Plant Health Assistant — Smart Plant Monitoring App

**Image-led overview with a translucent detail layer.** At 0.12s a reading and line chart sit above a plant image. A compact plant notice expands at the top by 2.30s. At 3.45s the page shows stacked white plant cards. At 5.75–6.90s a blurred backdrop supports a large changing reading and graph. [Nexux Lab on Dribbble](https://dribbble.com/shots/27753300-AI-Plant-Health-Assistant-Smart-Plant-Monitoring-App)

**Transfer** → A compact notification can identify which entity has changed. Before adopting a count-up, distinguish a measurement update from animation toward a value that was already known.

### 13 · Ai ecommerce app design

**Photographic apparel browse and product detail.** At 4.42s a collage and blue action introduce the shop. At 6.63s the home shows category pills and a promotional photo. At 8.85s a blue category selection leads into a grid. At 13.28s a product detail displays a single coat, price and action. [lazy kar for LazyInterface UI UX Team on Dribbble](https://dribbble.com/shots/25601805-Ai-ecommerce-app-design)

**Transfer** → Retain the active category while results arrive and on return from detail. Test a slow image load with a stable grid. The presentation fades do not establish a real loading policy.

### 14 · Ai ticket app design

**Ticket-shaped commerce and poster typography.** At 1.63s a purple ticket fills the top of the phone. Its illustrated offer and action are visible by 3.28s. At 6.57s a monochrome concert poster takes over. At 9.87s color-coded event tickets appear below filters. [lazy kar for LazyInterface UI UX Team on Dribbble](https://dribbble.com/shots/24667096-Ai-ticket-app-design)

**Transfer** → Use the ticket geometry as a consistently recognizable item across offer and listing. Keep event title and purchasing action legible when moving from editorial artwork into dense results.

### 15 · Ai ecommerce app design

**Luxury catalog with object-driven product reveal.** At 5.30s a bag is centered within the discovery card stack. At 7.95s a car occupies the same card slot. At 10.60s a white vehicle page shows a map and bid. The car image enters above the copy at 15.92–18.47s. [lazy kar for LazyInterface UI UX Team on Dribbble](https://dribbble.com/shots/25496650-Ai-ecommerce-app-design)

**Transfer** → Use object identity to bridge discovery and the specification page. Keep the amount, bid action and navigation available with still imagery; the camera movement is optional.

### 16 · Finly — Add Expense UI Animation | Potential

**High-chroma finance accents, durable confirmation.** At 2.87s bright panels occupy the finance overview. At 5.73s a chart fills a lime panel. At 8.62s a pale expense form replaces the dashboard. At 14.37s a success sheet appears above the dimmed form with a check and explicit success copy. [Potential(포텐셜) on Dribbble](https://dribbble.com/shots/26140256-Finly-Add-Expense-UI-Animation-Potential)

**Transfer** → A confirmation can preserve the form behind it as a visual reference. In an actual app, verify success only after storage or service acceptance, including repeat taps and retry.

### 17 · Video Streaming App - Xmas Design & Mobile Animation

**Poster gallery, landscape playback and storage progress.** At 4.47s a poster grid is visible. At 8.93s one title fills a detail view. At 13.40s the handset is landscape and a movie is playing. At 26.82s a separate yellow progress screen reads 62%, then a green checked Done state appears at 31.13s. [Fulcrum Rocks on Dribbble](https://dribbble.com/shots/23249728-Video-Streaming-App-Xmas-Design-Mobile-Animation)

**Transfer** → Orientation changes can support the viewing task. Restore the title detail after playback. Keep progress and finish readable without color and without waiting for an animated fill.
