# Expense tracker package trial

## Question

Can a fresh implementer produce a coherent personal expense tracker from a feature brief and the name of the published Flutter package? This is a single qualitative trial, not a comparison with other packages.

## Handoff

The builder received the [product brief](brief.md), a destination for the app, an SDK location and responsibility for build checks. No preset, visual reference, color, layout, component list, motion instruction or prior gallery design was supplied. The builder could consult the package's public documentation as an ordinary developer would.

## Review

Inspect the first usable result on an iPhone simulator. Check what the package actually supplies versus what the app defines locally. Exercise a purchase through entry, validation, history, overview and category breakdown. Preserve the images of the original design for the owner's review.

## Result · 8 December 2026

The [standalone iOS app](../../../examples/expense_tracker) resolves `soft_ui_flutter` 1.2.1 from pub.dev. The builder selected Soft Surface, a teal seed and 16 dp corners in its app theme. Fields, buttons, menus and navigation inherit the package styling. The overview card's foreground, its progress treatment, page spacing, category icons and information hierarchy are app decisions. The result has a clear monthly focal point and consistent controls. The history and breakdown are conventional lists. This single run shows what one builder produced with a package-only styling instruction.

Flutter analysis was clean and all three widget tests passed. On the iPhone 18 Pro simulator, an initial save inserted a history row while Overview still showed its previous total. The corrected build immediately changed December spending from $518.80 to $531.30, remaining budget from $281.20 to $268.70, and Dining from $66.60 to $79.10 after a $12.50 purchase. Verified required-field validation, cancellation, merchant search, the saved transaction's details and an empty search. The widget suite also checked a backdated purchase and isolation of monthly totals. A fresh launch restored fictional data. The final simulator session is on Overview in light mode.

[Four screen captures](evidence/preview.jpg) · [Dark overview](evidence/overview-dark.png) · [Saved expense detail](evidence/saved-detail.png)

### Follow-up: surface hierarchy

The owner identified the tonal-looking first result. Both builds select Soft Surface. In hosted 1.2.1, supplying a teal seed takes the generated ColorScheme path, changing the page and neutral cards along with the accent. On the same History screen the page/card pixels were #F5FBF6 / #EFF5F1. Removing the app's seed restored #F6F6F7 / #FFFFFF in the rebuilt simulator. The 16 dp setting is the same in both. The budget summary separately requests the primary fill. The simulator was left on History for comparison. [Matched screenshots](evidence/soft-surface-comparison.jpg)

A local package build now keeps the preset surfaces with a brand seed. The same History screen, built with a teal seed (0xFF00796B), measured #F6F6F7 on the page and #FFFFFF on the card. The independent trial continues to declare the hosted dependency. The verification used a temporary path override to test the unpublished fix. [Teal brand on Soft Surface](evidence/history-teal-accent.png)
