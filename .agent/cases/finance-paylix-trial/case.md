# Reference-led finance app trial

## Brief

A fresh designer receives a Finance Mobile App brief, the standalone mobile-app-design skill and the owner-selected Paylix frames by MD Mostahid. Use the original application boards and the additional App Store study as visual targets for a finished, connected phone prototype. All amounts, transactions and user records are fictional. Assumed review scope: light mode and a locally runnable prototype.

## Visual handoff

- [Original Paylix project](https://dribbble.com/shots/27071403-Paylix-Budget-and-Expense-Tracker-App) and [new App Store presentation](https://dribbble.com/shots/27318427-App-Store-Screenshots-Finance-Mobile-App), inspected 8 December 2026. The panels titled “Everything in One Place,” “Analyze Your Financial Activity,” and “Smart Planning Your Money” repeat the Home, Report and Plan screens. The poster headlines, device frames and pig mascot are outside the application viewport.
- The original frames show a purple balance surface joined to a light money sheet, a black insights strip, coloured category icons, a raised central add action, a segmented expenditure/income report with an inset total, savings progress and grouped preferences. Inspect phone-sized renders of these elements in context. Assess visual preference separately from the completion of a scripted flow.
- Test whether adding a realistic expense changes cash, the monthly list, expense total and relevant category consistently. Check a cancelled entry, restart, report mode switching, the savings and settings destinations, and the layout on a narrow device.
- Isolation: only the individual skill folder (including its local design usage guide), source frames and the assignment were supplied as project context. The present experiment explicitly supplies both the target and core destinations. It tests execution with a chosen reference, not autonomous inspiration choice.

## Observed results

The fresh operator produced Foldwell, a local web prototype with Home, Report, Plan, Settings and transaction entry. Review the [actual screens](evidence/screens.jpg), [matched Home and Report comparison](evidence/comparison.jpg), [simulator capture](evidence/simulator-home.png) and [prototype](prototype/index.html). Original test data, category distribution and budget labels differ from the designer's examples.

On the first visual pass, the report used a continuous ring; a reviewer identified that the designer's ring uses separated sectors and a percentage callout. The revised capture shows that treatment. The first Mobile Safari pass duplicated the operating-system status row; a device-specific adjustment removed the simulation on iOS and the final simulator capture confirms the fix. The final result includes these reviewer corrections. Owner visual approval remains open.

Independent checks: all four destinations rendered offline in desktop Chrome at 390 and 320 CSS pixels without horizontal overflow or page errors. Adding a $12.50 dining transaction reduced the balance from $15,485.70 to $15,473.20, increased expenses from $548.15 to $560.65, and increased Dining from $139.95 to $152.45. Income remained $4,635.00. Reload preserved the entry; cancelling a separate $40 draft preserved the previous balance. The prototype also rendered on the booted iPhone 18 Pro simulator in Safari. The simulated-device check verifies the Home render; the recorded interaction replay ran in Chrome.
