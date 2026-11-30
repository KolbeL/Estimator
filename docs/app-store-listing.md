# App Store Connect — Listing Reference

Reference doc for filling out the App Store Connect listing for Quick Project Estimator (iOS). Copy/paste source — not used by the app itself.

## App Name (30 char max)
```
Quick Project Estimator
```

## Subtitle (30 char max)
```
Fast Quotes for Any Trade
```

## Promotional Text (170 char max — editable anytime without review)
```
Create professional project estimates in minutes. Built for landscapers, contractors, and tradespeople who need fast, accurate quotes without the spreadsheet hassle.
```

## Description (4000 char max)
```
Quick Project Estimator helps contractors and tradespeople build professional, accurate project estimates in minutes — right from your phone.

WORKS FOR YOUR TRADE
Pick from 16 built-in trade templates — Landscaping, Painting, Plumbing, Roofing, HVAC, Flooring, Fencing, Drywall, Pool/Spa, Solar, Electrical, Concrete/Masonry, General Contracting, Door/Window, Interior Design, and Handyman — each with ready-to-use scope-of-work items you can save and reuse across every future estimate.

BUILD ESTIMATES FAST
- Add scope-of-work items with titles and descriptions
- Break down costs by Materials, Machinery Rentals, Labor, and Miscellaneous fees
- Attach job-site photos directly to an estimate
- Auto-calculated line totals and grand total, no manual math

LOOK PROFESSIONAL
- Add your company logo, contact info, and license numbers once — they appear automatically on every estimate
- Include your own terms & conditions boilerplate
- Export polished, client-ready PDF estimates and share them instantly

STAY IN SYNC
Create a free account to sync your business settings and saved estimates across all your devices — completely optional, and never required to use the app.

NO ADS. NO CATCH.
Quick Project Estimator is free to use, with no ads and no hidden fees. Your data is never sold or shared for advertising.

Perfect for small businesses and independent contractors who want to spend less time on paperwork and more time on the job.
```

## Keywords (100 char max, comma-separated — locked)
```
estimate,quote,contractor,invoice,landscaping,proposal,bid,trade,pdf,job,paint,roof,hvac,plumber
```
96/100 characters used.

Notes on why these and not others:
- Don't repeat words already in the App Name ("Project") or Subtitle ("Fast", "Quotes", "Trade") — those are already indexed by Apple's search alongside Keywords.
- Multi-word phrases (e.g. "job estimate") are wasted space — Apple's algorithm treats Keywords as a bag of individual words and recombines them across Name/Subtitle/Keywords, so listing "job" and "estimate" separately already covers "job estimate" searches.
- The app description is **not** indexed for search at all (only Name, Subtitle, Keywords are) — so trade names mentioned only in the description (Painting, Roofing, HVAC, Plumbing, etc.) aren't otherwise searchable, making them good keyword candidates.

## What's New (this version)
```
Quick Project Estimator is now available on iPhone! All your favorite features — trade templates, PDF estimates, photo attachments, and free cloud sync — now on iOS.
```

## Category
- Primary: **Business**
- Secondary: **Productivity** (suggested — adjust if you had something else in mind)

## Age Rating
Straightforward 4+ (no objectionable content) — fill out the standard questionnaire in App Store Connect accordingly.

## Support & Contact
- Support URL: `https://qpe.sodamoney.dev/support.html` (contact email shown there: `sodamoneyhelp@gmail.com`)
- Privacy Policy URL: `https://qpe.sodamoney.dev/privacy.html`

## App Privacy ("Nutrition Label") — Data Collection Declaration

Based on actual app behavior: Firebase Auth (email/password) + Firestore (settings & estimates, only when the user opts into Cloud Sync). No analytics, no ads, no location, no crash/diagnostics SDKs, no third-party tracking of any kind.

| Data Type | Collected? | Linked to User? | Used for Tracking? | Purpose |
|---|---|---|---|---|
| Email Address | Yes | Yes | No | App Functionality (account sign-in) |
| User ID | Yes | Yes | No | App Functionality (Firebase Auth UID keys Firestore data) |
| Photos or Videos | Yes | Yes | No | App Functionality (estimate photos, only if signed in to Cloud Sync) |
| Other User Content | Yes | Yes | No | App Functionality (estimate details, business settings) |
| Physical Address | Yes | Yes | No | App Functionality (customer address entered into estimates) |
| Name | Yes | Yes | No | App Functionality (customer name, company name) |
| Phone Number | Yes | Yes | No | App Functionality (business phone number in settings) |
| Precise/Coarse Location | No | — | — | — |
| Contacts | No | — | — | — |
| Browsing/Search History | No | — | — | — |
| Purchases | No | — | — | — |
| Usage Data | No | — | — | — |
| Diagnostics | No | — | — | — |
| Financial Info | No | — | — | — |

Important nuance: none of this is collected unless the user opts into Cloud Sync by creating an account — the App Privacy questionnaire doesn't have a "conditional" option, so it's declared as collected (since it *can* be), with the "only if you create an account" detail living in the privacy policy, which already states this correctly.

## Known Follow-up (tracked separately)
The in-app onboarding screen currently claims the app "does not collect data," which is inaccurate now that Cloud Sync exists — see task to fix `index.html` onboarding copy before or shortly after submission.
