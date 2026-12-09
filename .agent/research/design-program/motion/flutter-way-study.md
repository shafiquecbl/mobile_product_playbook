# The Flutter Way animation study

5 December 2026. All 11 local public motion APIs have owner approval. This study informs the next gallery review.

## Evidence

Screened 137 titles on the channel’s [Videos tab](https://www.youtube.com/@TheFlutterWay/videos). Selected 31 animation-related titles and three related loading or feedback lessons. Sampled original video frames from the first 21 seconds of each of the 34 lessons to examine their opening showcases. Some episodes reuse a series trailer. Findings below distinguish source-code observations from proposed gallery behavior. Coverage is of the video previews, without a full walkthrough, audio review or performance test.

## Gallery review

The owner selected the dot, drag, infinite slider, shimmer arrow, smart home, complex animation and 100-second challenge lessons alongside the earlier recommendations. Eight original interactive scenes are ready in the [gallery](http://127.0.0.1:8374/#/motion/flutter-way). Use the appearance control to compare light and dark. These are gallery trials. Package promotion follows owner review.

| Scene | Try this | Source concepts |
|---|---|---|
| [Carousel workshop](http://127.0.0.1:8374/#/motion/flutter-way/carousel) | Drag halfway, reverse, then cross the last/first seam in either direction. Compare the same picture in plain and parallax views. Change the indicator style, then switch to Postcard deck and select a thumbnail. | Fractional page position drives the indicator and image movement. In the deck, the foreground card and stacked cards change together as the swipe progresses. Multiple source lessons cover carousel, pagination, infinite browsing and travel photography. |
| [Task sheet](http://127.0.0.1:8374/#/motion/flutter-way/drag) | Check a packing item, drag the handle to expand the list over its summary, then collapse with the button. | The moving panel and the day summary share gesture progress. The drag evidence comes from the video preview. |
| [Smart home](http://127.0.0.1:8374/#/motion/flutter-way/smart-home) | Follow the shimmer chevrons to the lamp controls. Dim one room, swipe to the other and switch to night view. | A directional shader hints at an action. Room position, ambient lighting, the illustrated lamp and its numeric setting respond to user input. The instrument panel is also an adaptation of the linked-readout concept in the Tesla series. |
| [Archive choreography](http://127.0.0.1:8374/#/motion/flutter-way/choreography) | Archive a print, restore it mid-flight, then scrub the slider to inspect the sequence. | The complex-animation exercise opens an aperture, tips and clips a descending object, then closes the opening. One reversible timeline preserves the order. [Creator source](https://github.com/abuanwar072/Flutter-Blackhole-Animation/blob/39d86f99/lib/card_hidden_animation_page.dart) |
| [Onboarding challenge](http://127.0.0.1:8374/#/motion/flutter-way/challenge) | Move from the introduction into the listener profile, type a name, go back and return. | A shared image and sheet change proportions while the form enters. Typed data survives a reversed transition. |
| [Field journal](http://127.0.0.1:8374/#/motion/flutter-way/editor) | Fail a save, retry, then find the saved title via the side menu. Compare static and animated destination icons. | Pending, success and error at the action, selected icons, lateral drawer reveal, retained draft. Failures and saves are local simulations. |
| [Edition preview](http://127.0.0.1:8374/#/motion/flutter-way/edition) | Open the edition, watch its circular reveal and loading skeleton, then try the failure-and-retry path. | Branded launch, directional shimmer on predictable content and a recoverable animated error. |
| [Market basket](http://127.0.0.1:8374/#/motion/flutter-way/basket) | Add two products, expand the basket, change a quantity and return. | Product transfer, a compact cart and its expanded editable state. The grocery example uses the cart state to connect these views. [Creator source](https://github.com/abuanwar072/Flutter-Custom-Animation-Grocery-App/blob/21d2274/lib/screens/home/home_screen.dart) |

The index also links to the gallery’s existing saved-item, responsive-scroll, live-value and notice/undo recipes. Portfolio counter and progress animations belong in the live-value group. Its changing headline is a related text-reveal example. The original portfolio, Tesla and smart-home illustrations remain product-specific. [Portfolio source](https://github.com/abuanwar072/Responsive-and-Animated-Portfolio-Flutter/tree/98d37e8/lib/components)

## Original comparison proposals

| Priority | What to compare in the gallery | What would justify reuse |
|---|---|---|
| 1. Photo parallax | Show the same travel cards twice. In the second row the photo shifts inside the crop as the card follows the finger. Release halfway, reverse the swipe, and try reduced motion. | The card title stays readable, the image never exposes an empty edge, and a developer can reuse the effect in a media carousel with the same page controller. The original derives the transform and image alignment from fractional page position. [Video](https://www.youtube.com/watch?v=v_ozYdwKdaU) · [Author’s implementation](https://github.com/abuanwar072/Flutter-Parallax-Effect/blob/6ee5f74/lib/sliding_cards.dart) |
| 2. Submit feedback | Compare a standard Save with Save → saving → saved or retry. Preserve the button width, focus and the user’s input. Try an immediate completion, a slow request and a failed save. | Feedback must follow the actual operation and prevent duplicate submission. The example drives Rive error, check, reset and confetti through delayed local validation. Our gallery can demonstrate the underlying interaction using Material icons. [Video](https://www.youtube.com/watch?v=6dfrrZqvD3U) · [Author’s implementation](https://github.com/abuanwar072/Build-an-Animated-App-with-Rive-and-Flutter/blob/9a8ae6d/lib/screens/onboding/components/sign_in_form.dart) |
| 3. Selected navigation icon | Tap between Home, Library and Profile. First compare a static selected icon with one short movement on selecting a new destination. Keep the label and selected state visible after it settles. | Try rapid switching, reselecting the current tab and reduced motion. Keep route selection immediate. Test this as a gallery composition before deciding whether an asset adapter is worthwhile. [Video](https://www.youtube.com/watch?v=jq-GVjzezBQ) · [Related series implementation](https://github.com/abuanwar072/Build-an-Animated-App-with-Rive-and-Flutter/blob/9a8ae6d/lib/screens/entryPoint/entry_point.dart) |

Two further source checks informed the grouping. The [onboarding example](https://github.com/abuanwar072/Flutter-Onboarding-Animation/blob/e515e2c/lib/components/onboard_content.dart) uses page position within a sheet. The [splash example](https://github.com/abuanwar072/red_dot_splash_animation/blob/a3939f5/lib/splash_screen.dart) scales a circle as part of a branded launch. Both can remain examples while we evaluate the three comparisons above.

## Video index and reuse decisions

### Page position and looping galleries

One page position can drive the card, the dot and an optional thumbnail strip. Start with the existing swipe panels and pair them with an indicator. Looping also needs a correct accessible item count.

- [Flutter Animated Dot Indicator](https://www.youtube.com/watch?v=M9i8ayJgMI8)
- [Indicator Animation with Flutter](https://www.youtube.com/watch?v=xqAT-yJTTwM)
- [Flutter Intro/Onboarding Screen with Carousel & Animated Dots - NO Package](https://www.youtube.com/watch?v=JIi85iDVY5M)
- [Flutter Animated Infinite Slider - No Package](https://www.youtube.com/watch?v=u3Mm5Ic-7LM)

### Depth during a swipe

Explore finger-driven photo movement on a clipped card. Keep text on the card and give the image enough crop beyond its visible edge.

- [Parallax Scroll Effect with PageView in Flutter](https://www.youtube.com/watch?v=v_ozYdwKdaU)
- [Flutter Animated Travel App](https://www.youtube.com/watch?v=qUh-j8w9fLE)

### Navigation selection and drawer

The active icon can play once while the destination stays selected. Rapid tab changes should settle on the newest selection. The 3D sidebar is an app-specific navigation choice.

- [Build a Custom Bottom Navigation Bar in Flutter with Animated Icons from Rive](https://www.youtube.com/watch?v=jq-GVjzezBQ)
- [Animated Bottom Navigation Bar in Flutter with Rive - Episode 4](https://www.youtube.com/watch?v=AaHa7ecxX18)
- [Creating an Animated Sidebar Menu in Flutter with Rive - Episode 5](https://www.youtube.com/watch?v=Z37ukFI4Ot0)
- [Flutter Complete Bottom Navigation Bar - With custom Animation while changing the Tabs](https://www.youtube.com/watch?v=nY5_fW7_mqc)

### Forms and action feedback

Two different ideas are visible here. A form can reveal the next panel while keeping its context. A submitted action can show pending, success and error at its origin. The latter complements our content-loading API.

- [Build an Animated App with Rive and Flutter - Episode 1](https://www.youtube.com/watch?v=Td3xEWwRAQA)
- [Build an Animated App with Rive and Flutter - Episode 2](https://www.youtube.com/watch?v=ydmUoOBRtWQ)
- [Build an Animated App with Rive and Flutter - Episode 3](https://www.youtube.com/watch?v=6dfrrZqvD3U)
- [Bringing Life to Your Sign Up Form: An Animated Approach in Flutter](https://www.youtube.com/watch?v=jzuJ9t3lLhQ)
- [Flutter Pro Animation - Animated Login & Registration Page - Speed Code](https://www.youtube.com/watch?v=MTgEtUZtPqE)
- [100 Seconds Flutter Animation Challenge....How Quick Can You Be?](https://www.youtube.com/watch?v=1MyW5olYhiA)

### Task sheet and cart movement

Compare the draggable task panel with the existing sheet recipe, and cart travel with favourite transfer. A new package API needs a second use beyond the demo.

- [Flutter Drag Animation - Todo Animated App](https://www.youtube.com/watch?v=L_Q5fRhwHPE)
- [Flutter Custom Animation - Grocery App - Speed Code](https://www.youtube.com/watch?v=vCQQJ42zC58)

### Instrument panels and linked controls

A control changes both a reading and a diagram. Compose these with the existing value animation. Keep device illustrations and their meaning in the app.

- [Smart Home Animated App using Flutter - Part 1](https://www.youtube.com/watch?v=7l-0x1Y7d1M)
- [Smart Home Animated App using Flutter - Part 2](https://www.youtube.com/watch?v=cfOaL_-VHWI)
- [Animated Tesla Car Control App - Episode 1 - Flutter Pro Animation - Speed Code](https://www.youtube.com/watch?v=P629-Z3py1Y)
- [Animated Tesla Car Control App - Episode 2 - Flutter Pro Animation - Speed Code](https://www.youtube.com/watch?v=0BSRmp1zE1Y)
- [Animated Tesla Car Control App - Episode 3 - Flutter Pro Animation - Speed Code](https://www.youtube.com/watch?v=pJD1qmRjmBo)
- [Animated Tesla Car Control App - Episode 4 - Flutter Pro Animation - Speed Code](https://www.youtube.com/watch?v=gTC4FMXRRFM)

### Launch, ambient scenes and technique exercises

The expanding splash mark, directional shimmer, animated error illustration and day/night scenery are useful art-direction references. Default to static scenes when motion is reduced.

- [Splash Screen Animation with Flutter](https://www.youtube.com/watch?v=Uoseoozsuiw)
- [Shimmer arrow animation in Flutter - ShaderMask](https://www.youtube.com/watch?v=Mu14EG4AbE8)
- [Learn Flutter Animation by Doing - Build Complex Animations the Simple Way](https://www.youtube.com/watch?v=pkFOobBYijc)
- [404 Error Animated Page - Flutter UI - Speed Code](https://www.youtube.com/watch?v=qAQ7HOnI_Cg)
- [Day and Night Mood Animation - Flutter Animation - Speed Code](https://www.youtube.com/watch?v=uS_SoJWzRXY)

### Loading and error feedback

Use a skeleton for first load where the next layout is predictable. Keep valid content on refresh using SoftAsyncContent. Existing notices can present a recoverable error.

- [Create a Shimmer Loading Effect on Flutter](https://www.youtube.com/watch?v=-SpAkwgPIHU)
- [Flutter Display Data from API with Skelton Loading & Custom Error Message](https://www.youtube.com/watch?v=lg8TiLIgyoU)
- [Flutter Custom Error Message - Flash Message](https://www.youtube.com/watch?v=UWXC0DHIIfQ)

### Portfolio presentation

The portfolio is a showcase. Its presentation does not establish a new mobile interaction for this package.

- [Responsive and Animated Portfolio Website & App - Episode 1 - Flutter UI - Speed Code](https://www.youtube.com/watch?v=G_ZIJseX6AU)
- [Responsive and Animated Portfolio Website & App   Episode 2](https://www.youtube.com/watch?v=KopZ01vN4uE)
