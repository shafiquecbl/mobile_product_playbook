# Relay shift handover

Open [the specimen](index.html) and follow **Inspect fault → Take over bench → Shift handover**. The example shift, shop and people are fictional. The incoming technician finishes when Bench 04 shows their ownership. The printer fault stays open for their next shift check.

## Direction

I inspected all three supplied boards. The middle Tasks & To-Dos screen in the supplied workspace board most closely matches choosing a work item by priority. Its muted ground, quiet white cards, priority at the top and short left-aligned titles make individual tasks easy to locate. The Airbnb board supplies the clearest list-to-detail example, but its large photos would push the fault below the fold. Math Solver’s compact history rows suit routine work, but give an unassigned bench too little emphasis. The gallery supplies adjacent task examples. Its authorship, release status and direct repair-shop evidence are unknown. This direction is designer-selected and awaits owner review.

The phone crop (retained locally) was inspected directly beside the implementation at 390 px wide. In the selected frame, a compact priority marker introduces each task. Relay keeps that reading order and soft containment, gives the bench number the strongest weight, and replaces category filters with a direct route to its fault. At this scale the reference’s first card starts about 175 px down, Relay’s at 248 px. The extra space identifies the shift and the ownership gap. Looking at the two card crops together, the fault and the reachable action justify a taller first card. Quiet, ruled rows keep already-covered benches secondary. I removed redundant section counts after inspecting the first render.

## Second view and proof

On [handover](handover.png), the decision is which bench needs attention. On [fault detail](fault.png), job 1842 and Bench 04 stay visible while Mara’s observation and next diagnostic check explain what the incoming technician accepts. Taking ownership changes both views. The rust fault marker persists on detail until the repair changes. The visual assets are original CSS and text. The reference crop comes from the supplied gallery.

Both captures are 390 × 844 CSS px from local desktop Chrome. Operator checks covered Tab and Enter on the first action, focus on entering detail and returning, successful acknowledgement, repeat activation, refresh, and a simulated storage-write failure followed by retry. At 320 px and 200% text, both screens wrapped without horizontal overflow. Secondary text on the canvas measured 5.3:1, priority text on white 7.0:1 and the primary label 10.0:1. Ownership is stored in this browser; a shared shop implementation needs a server-side claim and a response when another technician takes the bench first. Native assistive technology, actual device use and technician usability remain untested.
