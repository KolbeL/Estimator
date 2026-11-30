# App Review response: Guideline 2.1 (Information Needed), v1.1.0

Where this goes: App Store Connect > your app > the version > **App Review Information > Notes**.
Fill in the three `[BRACKETED]` items first. Delete this header before pasting.

Before resubmitting, also see "Before you resubmit" at the bottom. The notes below say account
deletion exists in the app; that is only true once the next build ships it.

---

## Paste into the Notes field

**1. Screen recording**
A screen recording captured on a physical iPhone running the latest iOS, starting from app launch and showing
the full flow, is here: [LINK TO RECORDING, e.g. an unlisted video or iCloud link that does not expire]

**2. Purpose and audience**
Quick Project Estimator is a business tool for contractors and tradespeople (landscaping, painting, plumbing,
roofing, HVAC, flooring, fencing, concrete, electrical and similar trades) and other small service
businesses. It replaces paper and spreadsheet quoting. The user builds a bid on their phone (client info, scope
of work, materials, machinery rentals, labor, miscellaneous costs, tax), uses built-in material calculators
(paint, drywall, flooring, pavers, concrete, gravel, roofing, fencing and more) to work out quantities, then
exports a branded PDF bid. After the job they can turn the bid into an invoice (with deposit and balance due)
and export that as a PDF. PDFs are shared with the customer through the standard iOS share sheet. The app
is free, with no ads and no in-app purchases.

**3. How to use the main features**
No account or login is required for any feature. Everything below works on first launch.
- First launch shows a short setup: pick a trade, enter business info (name, phone, email, optional logo),
  set tax rate and terms. All of it can be skipped or edited later in Settings (gear icon).
- Tap **New**, then enter a customer name (required).
- Scope of Work: **Add Item**, or **Insert Template** to add the trade's ready-made scope items.
- Materials, Machinery Rentals, Labor and Miscellaneous: add rows, or open the **Material Calculator** to
  calculate quantities and add them to Materials.
- Tap **Export Bid** to create a PDF and open the iOS share sheet. Tap **Export Invoice** to set the invoice
  details and export an invoice PDF.
- Settings: company details, logo, theme colors, light/dark appearance, bid and invoice terms.

Optional Cloud Sync (Settings > Cloud Sync): users can create a free account to back up settings and saved
estimates and use them on other devices. It is not required to use the app. For review, a demo account is
provided:
- Email: [DEMO ACCOUNT EMAIL]
- Password: [DEMO ACCOUNT PASSWORD]

Account deletion: Settings > Cloud Sync (while signed in) > **Delete account**. The user enters their
password to confirm, then the account, the synced settings and every saved estimate (including photos) are
permanently deleted from the cloud. Data stored only on the device is not affected. A **Forgot password?**
link on the sign-in screen sends a reset email.

User-generated content: none shared. Estimates and settings belong to the individual user and are never shown
to other users, so there is no public content, reporting or blocking. Paid content or features: none.

**4. External services and tools**
- Google Firebase Authentication: email and password sign-in for optional Cloud Sync.
- Google Cloud Firestore: stores a signed-in user's settings and saved estimates (including attached photos).
- Firebase JavaScript SDK, loaded from Google's CDN (gstatic.com).
- jsPDF and jsPDF-AutoTable: generate the PDFs, loaded from cdnjs.cloudflare.com.
- Capacitor (open-source runtime) and its Camera, Filesystem and Share plugins, for photos and the share sheet.
No payment processor, advertising, analytics, tracking or AI services are used.

**5. Regional differences**
The app works the same in every region, with no region-specific features or content. It is in English.
Amounts display with a dollar sign and measurements use US units (sq ft, cu yd) in the calculators. The tax
rate is entered by the user.

**6. Regulated industries and third-party material**
Not applicable. The app is a quoting and invoicing tool and does not provide regulated services. License
numbers shown on PDFs are text the user types for their own business. The app contains no protected
third-party material.

---

## Recording script (physical iPhone, latest iOS, about 3 to 4 minutes)

Use a TestFlight build of the exact build you are submitting. Start the recording before launching the app.

1. Launch the app from the Home Screen (cold start). Walk through onboarding: trade, business info, tax and terms.
2. New estimate: enter a customer, add scope items (Add Item and Insert Template).
3. Add materials, then open the Material Calculator, pick a calculator, enter numbers, add to Materials.
4. Add machinery, labor and a misc item. Show the grand total.
5. Export Bid: show the share sheet with the PDF.
6. Export Invoice: set deposit, export, show the share sheet.
7. Settings: show company info, logo, theme colors, appearance.
8. Cloud Sync: create an account, sign out, sign in with the demo account, save an estimate to the cloud.
9. Delete Account: show the confirmation and the result.

## Before you resubmit

- **Account deletion is in the code (commit 40717ab) but not in the rejected build 3.** It needs a new build
  (build 4). Test it on a real account first: the Firestore security rules are not in this repo, so confirm
  they allow the owner to delete their own settings, estimates and photos.
- The onboarding welcome text still says the app "does not collect data". Fix it in the same build.
- Create a demo Cloud Sync account for the reviewer, and fill in the bracketed items above.
- The privacy policy at qpe.sodamoney.dev should say accounts can be deleted inside the app.
