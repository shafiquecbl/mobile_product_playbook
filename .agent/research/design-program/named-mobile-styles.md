# Names designers use to find mobile UI styles

[Open the visual atlas](styles/atlas/index.html) for an attributed example of every term in this register and three combinations.

3 December 2026. Start a reference search with these names. Add the product task, for example “Bento grid home energy dashboard,” “inset grouped settings iOS” or “minimal outlined VPN server list.” Different catalogues mix movements, compositions, themes and rendering effects under “style.” Record which part of the screen each term describes. A useful brief can combine several terms.

The literal search **“what are different visual styles for mobile app design”** returned Android's theming guidance and Taskade's app style guide. Android describes colors, type and shapes as theme attributes. Taskade mixes systems, finishes, appearance modes and brand directions. Searching with specific terms surfaced a designer's demonstration gallery, primary-source histories and actual components. The following vocabulary uses both broad searches and those narrower checks. [Android theme guide](https://developer.android.com/design/ui/mobile/guides/styles/themes) · [Taskade app styles](https://www.taskade.com/learn/genesis/app-styles) · [David Farina's visual catalogue](https://www.davidfarina.com.br/en/design-styles)

## How far the research has reached

| Evidence | Coverage on 3 December | What it establishes |
|---|---|---|
| Search vocabulary | 20 entries below, comprising seven aesthetic or movement entries, six composition or component entries, and seven material or system entries. Several entries include synonyms. | Names to look up and a way to inspect each one. |
| Product references | 14 product-led directions in the wider survey. Six have complete walking-guide specimens using the same walk. | Different ways to lead with a headline, a map, a photograph, a measurement, a graphic message or an illustration. [Product survey](visual-languages.md) · [Six walking-guide screens](directions/index.html) |
| Surface finish | Ten VPN treatments. A subset of four has a geometry-controlled comparison. The same four now have a second, stateful task. | Filled, outlined, flat/ruled and frosted families can carry selection, focus, review, recovery and confirmation through this browser fixture. [VPN surfaces](styles/index.html?set=surfaces) · [Timed entry](styles/admission/index.html) · [Checks and open questions](styles/admission/README.md) |
| Arrangement | Four energy dashboards share six circuits. | A different experiment for comparing tile spans, flow and aligned rows. [Layout evidence](styles/layouts/index.html) |

The counts answer different questions and overlap. The strongest cross-task evidence currently applies to four surface finishes. Product fit, aesthetic preference and native behavior are separate decisions.

## Whole-interface aesthetics and recognizable movements

| Search term | What to look for in an actual reference | What to check on a phone |
|---|---|---|
| Minimalist / minimal UI | Few competing elements, intentional whitespace, restrained palette and strong typography. NN/g measured these characteristics in a sample of web designs. | Ask a newcomer to find secondary actions. Removing labels can make a sparse screen harder to use. [NN/g original study](https://www.nngroup.com/articles/characteristics-minimalism/) |
| Flat / flat 2.0 / almost flat | Flat UI uses simple two-dimensional shapes. Almost-flat designs restore selective depth or boundaries to communicate what can be pressed. A visually busy interface can also be flat. | Compare a tappable row and static text at rest. Retain a visible signal for interaction. [NN/g analysis](https://www.nngroup.com/articles/flat-design/) |
| Swiss / International Typographic Style | Disciplined grid, deliberate asymmetric composition, strong typographic alignment and sans serif type. This name has a historical meaning. | Keep the grid legible when a time, headline or location wraps. [Swiss National Library](https://www.nb.admin.ch/en/the-international-style-1950-1970) |
| Editorial / print-inspired | A hierarchy of titles, sections, rules, text and imagery gives the product a recognizable publication voice. | Compare a short story, a feature and a utility screen. Serif alone cannot organize the content. [Guardian design account](https://www.theguardian.com/gnm-press-office/2018/jan/14/guardian-and-observer-launch-new-tabloid-format-and-digital-redesign) |
| Neo-brutalism / neobrutalism | Strong ink-like outlines, conspicuous typography, hard offset shadows or abrupt blocks of color. Contemporary libraries differ in how far they push it. | Check if every card looks equally urgent and if the primary action remains easy to find. [Practitioner's component library](https://neobrutalism.com/docs) · [NN/g review](https://www.nngroup.com/articles/neobrutalism/) |
| Illustrated / hand-drawn / playful | Identity can come from the same shape vocabulary in characters, icons and UI. Hand-drawn work can use a more irregular line. A playful brand may also use geometric art. | Compare two sibling actions and the error state with art removed. The screen still needs words or state cues. [Duolingo design team](https://blog.duolingo.com/shape-language-duolingos-art-style/) · [Mailchimp brand team](https://mailchimp.com/resources/new-brand-announcement-2018/) |
| Retro pixel / 1-bit | A constrained palette and purposeful pixel grid can organize imagery, iconography and borders. Panic's product is a dedicated handheld with explicit display constraints. | Check letterforms on the actual target device. For a modern phone, use system text when an authentic pixel face harms reading. [Designing for Playdate](https://help.play.date/developer/designing-for-playdate/) |

## Compositions and component families

| Search term | How the recognizable structure works | Useful distinction on a phone |
|---|---|---|
| **Bento UI / Bento grid / modular tile dashboard** | A coordinated mosaic of bounded modules has shared alignment and spacing. Deliberately different tile spans usually reflect editorial priority. The component author shows a concrete asymmetric four-panel arrangement. | Define tile order and spans at compact width. If it stacks, describe the mobile arrangement separately. Rounded corners alone do not establish a Bento composition. [Aceternity example](https://ui.aceternity.com/blocks/feature-sections/bento-grid) |
| Card-based / card stack / media cards | Each bounded unit gathers facts and actions about one item. Cards can have equal heights, fill, outlines or shadows independent of the arrangement. | Try comparing two similar records and navigating from a card with multiple actions. An aligned list may make comparison easier. [NN/g card definition](https://www.nngroup.com/articles/cards-component/) · [Android grouping guidance](https://developer.android.com/design/ui/mobile/guides/layout-and-content/content-structure) |
| Masonry / staggered grid / waterfall layout | Content of varying heights flows into columns. Pinterest's reference implementation documents constant column width for its default arrangement. | Useful for browsing imagery. Inspect reading order, focus order, stable scroll and how users locate an earlier image. [Pinterest Gestalt implementation](https://github.com/pinterest/gestalt/blob/master/packages/gestalt/src/Masonry/README.md) |
| Inset grouped lists / grouped settings | Multiple rows share a single inset outer surface with rounded group corners and interior separators. | Keep trailing values and accessory actions aligned across the group, including long labels. [UIKit grouped table style](https://developer.apple.com/documentation/uikit/uitableview/style-swift.enum/insetgrouped) |
| Full bleed / edge-to-edge / immersive | Photography, art, a map or canvas occupies most of the screen. Toolbars and metadata sit on or near that content. | Replace bright and busy images, test the safe area, and keep a readable fallback when artwork is absent. [Apple Music player](https://artists.apple.com/support/5333-ios-17-whats-new) |
| Outlined / border-led / ghost / filled / tonal | These terms describe the treatment of surfaces and controls. They can be combined in one hierarchy. Radix exposes variants such as surface, outline, soft, solid and ghost. | Inspect the CTA, field, utility icon and selected state together. Preserve hit area even when a utility control's visible boundary disappears. [Radix button variants](https://www.radix-ui.com/themes/docs/components/button) |

## Materials, rendering effects and branded systems

| Search term | Identifying feature | Decision and safeguard |
|---|---|---|
| Skeuomorphic / tactile / analogue | A visual or interactive metaphor borrows recognizable cues from a real object, such as a dial, notebook or instrument. | Ask which part of the reference helps someone operate it. Offer an accessible, precise way to set a value. [NN/g skeuomorphism](https://www.nngroup.com/articles/skeuomorphism/) · [Lux designer on physicality](https://www.lux.camera/physicality-the-new-age-of-ui/) |
| Neumorphism / soft UI | A low-contrast surface appears raised or pressed into the same material, usually through opposing highlights and shadows. | Show selection or disabled state with a second signal. Try strong lighting and low display contrast. [Malewicz's terminology](https://www.youtube.com/watch?v=d6tYtyLGQlk) · [Matched soft-relief specimen](styles/index.html) |
| Glassmorphism / frosted glass / translucent UI | A translucent layer reveals part of the content beneath, commonly with blur or edge highlights. Apple's Liquid Glass is a particular platform design with its own guidance. | Move dark and light imagery beneath it. Provide an opaque equivalent. Restraining glass to floating controls can preserve reading contrast. [Malewicz on glassmorphism](https://michalmalewicz.medium.com/glassmorphism-in-2021-b6a8e3e8f509) · [Apple design session](https://developer.apple.com/videos/play/wwdc2025/219/) |
| Claymorphism / soft 3D | A rounded, inflated-looking object has substantial visual volume even without a real-world counterpart. This treatment often starts with illustration or a small set of objects. | See whether the effect still reads at icon size and whether the form actually signals interactivity. [Malewicz's original claymorphism article](https://uxdesign.cc/claymorphism-in-user-interfaces-1757fabaa377) |
| Mesh gradient / aurora gradient | Localized areas of color blend across a field. A gradient is a background or asset recipe. It can sit behind minimalist, glass or ordinary solid controls. | Test the exact text crop at multiple sizes and provide a static state when needed. Mesh gradient has a precise rendering API. Terms such as “aurora” vary across design catalogues. [Apple MeshGradient](https://developer.apple.com/documentation/swiftui/meshgradient/) |
| Material Design / Material 3 Expressive | Google's documented system combines surfaces, type, shape, color and motion. Its expressive guidance gives designers latitude in grouping, prominence and shape. | Distinguish the stock SDK appearance from the design decisions made for the brand. Emphasize the few actions that earn it. [Google's 2014 introduction](https://developers.googleblog.com/en/this-is-material-design/) · [Google's expressive research](https://design.google/library/expressive-material-design-google-research) |
| Metro / Modern UI | Microsoft's Windows Phone design team's historical language drew on wayfinding and typography, using digital content and type to establish identity. | Useful for references on labels, typographic rhythm and tiles. Assess modern touch behavior independently. [Windows Phone design team](https://blogs.windows.com/windowsdeveloper/2011/02/17/from-transportation-to-pixels/) |

Dark/light, high contrast, monochrome, capsule, small-radius and gradient are useful qualifiers. A dark app can be editorial, instrument-like or glass-led. For a specific brief, search with an additional axis such as “dark monochrome instrument panel” or “minimal light outlined settings screen.” Accessibility requirements apply across all directions.

## Compare four arrangements on the same phone dashboard

[Open the working layout comparison](styles/layouts/index.html) · [Four-layout image](styles/layouts/comparison.png) · [Bento at phone width](styles/layouts/bento-phone.png)

Each version contains the same six household circuits, total, units, six-hour traces and per-circuit detail. In Bento, the lead cell spans two rows and two columns. In the equal grid all cells share the same size. In masonry, each variable-height cell flows into the shorter column. The compact list puts the numbers on one right-hand edge. Tap a circuit to compare its six hourly readings. Turn on the optional gradient to see how a finish can travel across arrangements.

A Chromium replay at 320, 390, 768 and 1450 CSS pixels verified all 24 detail actions at each width, the Bento spans, equal-grid heights, variable masonry heights, non-overlapping cell bounds, minimum 44-pixel targets and no horizontal overflow. All four retain descending consumption order in the document. Screen-reader speech and task performance require separate review.

## Read our real references accurately

- **Approved Math Solver AI Home.** A full-width featured card sits above three equally sized tools and a recent entry. The two variants change the featured content. Use *light filled-card dashboard, lime feature card, equal shortcut grid, floating pill navigation*. The hero and compact modules can motivate a future Bento-inspired exploration. The screenshot alone offers limited evidence of the deliberate unequal multi-column tile composition usually sought with “Bento grid.” [Approved Home](../../cases/first-app/app-design/ios-home/companion-and-workspace.png)
- **Study Buddy reference.** The central reference screen uses a hero offer, three tool tiles, and a task list. The relationship between one focal module and several compact tools makes *Bento-inspired hierarchy* a plausible design search. Describe the actual mobile geometry as a hero-and-shortcuts dashboard, and reserve *Bento grid* for a specimen that clearly shows its tile spans. [Recorded design reference](../../cases/first-app/product-brief.md)
- **White-and-teal VPN reference.** Important visible cues are a light canvas, restrained borders, a large timer and central circular power action, plus compact server rows. Use *minimal white-and-teal utility, outlined server list, circular CTA, numeric display*. Calling the entire screen outlined would lose the filled primary action and its subtle depth. [Owner's preference record](../../cases/first-app/design-retrospective.md)

## Search record and boundary

The literal broad query is recorded above. Additional queries used the following wording.

- “mobile app UI design styles visual styles skeuomorphism flat material minimalism neomorphism brutalism bento glassmorphism editorial list UI”
- “Bento grid UI Aceternity UI Bento grid similar Apple feature section grids documentation”
- “What is masonry layout Pinterest Gestalt masonry documentation”
- “flat design Flat 2.0 Nielsen Norman group design minimalism flat 2.0 signifiers interaction”
- “minimalism web design characteristics study Nielsen Norman Group What is minimalist design flat is different”
- “neumorphism in user interfaces author Malewicz original glassmorphism UI trend 2021 Malewicz official”
- “Material Design original designer material metaphor Google layered surfaces material paper 2014 material design introduction”
- “skeuomorphism Microsoft design blog flat digital authentic metro user interface Metro typography transportation signs original Microsoft history”
- “claymorphism soft 3D puffy double inner shadow by Malewicz original minimalism flat neumorphism”

The broad queries supplied searchable names. Component authors supplied observable implementations, design teams supplied product accounts, and original research supplied cautions about signifiers. The narrower follow-ups changed three decisions: distinguish Bento from masonry, treat cards and outlines on separate axes, and let a branded design system vary across tasks. There is no closed universal list. For each new brief, search adjacent vocabulary and current products, show complete candidate screens, then shortlist main widgets only after the owner approves a direction. [Product directions and evidence](visual-languages.md)
