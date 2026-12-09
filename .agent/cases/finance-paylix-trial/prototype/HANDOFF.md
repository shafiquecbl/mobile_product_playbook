# Foldwell mobile prototype

Open `index.html` locally. The fictional ledger starts on 8 December 2026. Its four tabs cover balances and recent entries, monthly reports, savings and budgets, and preferences. The raised plus opens transaction entry from any tab.

## Visual direction

The selected sources are [MD Mostahid’s original Paylix boards](https://dribbble.com/shots/27071403-Paylix-Budget-and-Expense-Tracker-App) and the [later App Store gallery](https://dribbble.com/shots/27318427-App-Store-Screenshots-Finance-Mobile-App). The supplied Home, Report, Plan, Settings and entry frames established the screen hierarchy. The store close-ups clarified the purple fold across the balance header, white ledger sheet, black insight strip, separated ring sectors and floating center action. Their promotional headlines, phone bezels and pig illustration sit outside the product viewport.

The prototype uses an original Foldwell mark, illustrated avatar, local vector icons, CSS gradients and system typography. At 390 × 844, 16 px margins align the ledger, cards and report list. The report’s striped sector, numeric labels and focusable segments make the chart readable in multiple ways. Tap a sector to select it, or a category row to inspect the entries.

## State and replay

One signed integer-cent ledger supplies the month-end balance, entries, income, expenses, category totals and budget usage. The opening balance is $7,833.65 before the first seeded month. The initial December view shows $15,485.70, with $4,635.00 income and $548.15 expenses. The savings goal is a separately recorded amount. Editing it does not create a transaction.

Record **Olive & Rye**, **Dining**, **$24.50** on **8 December**. Home becomes **$15,461.20**. Report shows **$572.65** expenses and **$164.45** Dining. Keeping a draft before saving restores it on return. Invalid amounts and missing names preserve the fields. Saved entries and preferences use browser local storage. Drafts use session storage. To see the untouched fixture again, open the prototype in a fresh browser profile.

## Verification

Chrome exercised the four tabs, positive and negative entries, draft recovery and discard, zero-value rejection, reload persistence, search and empty months, bar/ring switching, selectable sectors, a one-cent category, budget editing and balance privacy. The six routes fit a 320 px layout with a 200% root text size in the operator check. The attached 390 × 844 captures cover each tab, entry, saved Home and category selection. Physical-device assistive-input checks and participant usability testing remain open.

