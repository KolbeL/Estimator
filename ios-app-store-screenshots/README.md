# iOS App Store screenshots (v1.1.0)

6.9" iPhone display (iPhone 17 Pro Max), **1320 x 2868 px portrait**, captured from the real app in the iOS Simulator.
Upload these in the iPhone **6.9" Display** slot only. App Store Connect scales them for the other iPhone sizes.

Demo data: fictional company "Cedar & Stone Landscaping" (fake logo, brand color #1F6B4A, accent #D98A2B), with a fictional
bid and invoice for "Margaret & Daniel Okafor". The onboarding screens use the app's default blue, as a new user sees them.

## Upload set (`dark/`, numeric order, App Store Connect allows 10)

| # | Screen |
|---|--------|
| 01 | Estimate: client info and scope of work |
| 02 | Materials |
| 03 | Material calculator (pavers) |
| 04 | Scope templates for the trade |
| 05 | Export Invoice: deposit and balance due |
| 06 | Exported bid PDF |
| 07 | Exported invoice PDF |
| 08 | Onboarding: pick your trade |
| 09 | Customization: theme colors, appearance, branding |
| 10 | Onboarding: set up your business |

## Light set (`light/`, optional alternate, same numbers as dark)

01, 03, 05, 08, 09. The PDF screens look the same in either mode, so they are in the dark set only.

## Extras (`dark/extras/`, `light/extras/`)

Spare screens to swap in: machinery and labor, grand total with export buttons, settings branding/logo,
onboarding tax and terms, color picker.

Not included: onboarding step 1 (welcome), because its text still says the app "does not collect data".
Add it once that text is corrected.

## Product page header (`header/`)

Apple's optional header artwork, PNG with no transparency:

- `header-universal_16x9_5244x2950.png`: one file that serves both the product page header and search results (recommended).
- `header-wide_21x9_3840x1646.png`: header only, wider crop.

Same copy as the Google Play feature graphic, with real app screens in phone frames.

`demo-company/` holds the fake logo.
