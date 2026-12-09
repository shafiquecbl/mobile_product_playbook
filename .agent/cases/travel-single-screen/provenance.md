# Wayfare · Lisbon weekend

The single screen is the itinerary for a booked trip before its first train departs. A traveller can read the updated departure and origin together, find the ticket action, then check the later hotel booking. The route, arrival estimate, hotel and December dates are fictional booking fixtures. Times are local.

## Original frame

- Publisher and app — KDE, KDE Itinerary.
- [Official app page](https://apps.kde.org/itinerary/) and [publisher’s original timeline PNG](https://cdn.kde.org/screenshots/itinerary/kde-itinerary-timeline.png).
- Mobile evidence — the first screenshot in the [Android Google Play listing](https://play.google.com/store/apps/details?hl=en_US&id=org.kde.itinerary) is the same image. [First Google Play screenshot, original size](https://play-lh.googleusercontent.com/LnhBoTTrPdX_azsjliuX2yi9jurIFFZcJsawBjJ6mIkVE3wAX87bKW-raCXXsYQ3XOwAH_u-973b-dqEiOiM=s0).
- Both publisher and Play assets were retrieved on 8 December 2026. Their SHA-256 values match exactly: `9ba70c2ede80e97191b8607ab362678dc9a6a6daca8967ff179c8419ba7d60aa`.
- The source is the edge-to-edge 480 × 720 “My Itinerary” screenshot. Crop: none. The hotel continues below its original lower edge. No captions, hardware, or browser surround appear in the source.
- Reference copyright belongs to its respective owner. The screenshot is included for attributed design comparison.

## Reading order and actions

KDE groups today’s travel into timed booking panels, with origin and destination visible inside the train panel. Wayfare keeps the date grouping and booking order. The revised train departure leads the rail panel, with the old time explicitly labelled. Each booking has its own action. Trips in the top-left returns to the trip list. The ticket and hotel booking actions represent their respective document/detail destinations. The supplied HTML is a static layout study.

## Files

- `comparison.png` — the original on the left and the Wayfare rendering on the right, each exactly 480 × 720 pixels.
- `reference.png` — unmodified publisher PNG.
- `layout.png` and `layout.html` — Wayfare screen and editable self-contained HTML.
