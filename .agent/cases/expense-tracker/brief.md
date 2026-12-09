# Personal expense tracker

A mobile UI prototype for someone who wants to check where this month's money went and quickly record a purchase.

## Features

- Overview of spending for the selected month, the monthly budget, the amount remaining, and recent purchases.
- Transaction history with a merchant search, a category filter, and access to an expense's details.
- Expense entry with a merchant, positive amount, category, and date. Saving updates the history and overview for the relevant month. Cancelling leaves the data unchanged.
- Spending breakdown by category. A reader should be able to identify the largest category and the amount spent there.

Use fictional local data for two months and one currency. Keep updates in memory for the session. Include an empty search result and a way to correct an invalid amount. Bank connections, accounts, sign-in, and backend services are outside this prototype.

## Package

Use the published Flutter package `soft_ui_flutter`.

## Example acceptance check

Record a 12.50 café purchase in the selected month. Find it by merchant, open its details, and verify that the monthly total and category spending increase by 12.50.
