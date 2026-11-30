# iOS App Store screenshots (v1.1.0)

Two size sets, captured natively from the real app in the iOS Simulator (no scaling):

| Folder | Device | Size | Use |
|--------|--------|------|-----|
| `iphone-6.3in_1206x2622/` | iPhone 17 Pro | **1206 x 2622 px** | **Upload this one.** It is what App Store Connect's iPhone 6.1" / 6.3" slot accepts (1206x2622 or 1179x2556). |
| `iphone-6.9in_1320x2868/` | iPhone 17 Pro Max | 1320 x 2868 px | Optional, only for a 6.9" slot if App Store Connect shows one. |

Both sets have the same screens and numbering.

Demo data: fictional company "Cedar & Stone Landscaping" (fake logo, brand color #1F6B4A, accent #D98A2B), with a fictional
bid and invoice for "Margaret & Daniel Okafor". The onboarding screens use the app's default blue, as a new user sees them.

## Upload set (`dark/` in either folder, numeric order, App Store Connect allows 10)

| # | Screen |
|---|--------|
| 01 | Estimate: client info and scope of work |
| 02 | Materials |
| 03 | Material calculator: paver results |
| 04 | Material calculator: all 14 calculators |
| 05 | Scope templates for the trade |
| 06 | Export Invoice: deposit and balance due |
| 07 | Exported bid PDF |
| 08 | Exported invoice PDF |
| 09 | Onboarding: pick your trade |
| 10 | Customization: theme colors, appearance, branding |

## Light set (`light/`, optional alternate, same numbers as dark)

01, 04, 06, 09, 10. The PDF screens look the same in either mode, so they are in the dark set only.

## Extras (`dark/extras/`, `light/extras/`)

Spare screens to swap in: machinery and labor, grand total with export buttons, settings branding/logo,
onboarding business setup, onboarding tax and terms, paver calculator (light). The 6.9" extras also include the color picker.

Not included: onboarding step 1 (welcome), because its text still says the app "does not collect data".
Add it once that text is corrected.

## Product page header (`header/`)

Apple's optional header artwork, PNG with no transparency:

- `header-universal_16x9_5244x2950.png`: one file that serves both the product page header and search results (recommended).
- `header-wide_21x9_3840x1646.png`: header only, wider crop.

Same copy as the Google Play feature graphic, with real app screens in phone frames.

`demo-company/` holds the fake logo.
