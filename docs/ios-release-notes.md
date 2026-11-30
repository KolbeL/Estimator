# iOS build and release notes

## Shipping a TestFlight build

```bash
export PATH=/opt/homebrew/lib/ruby/gems/4.0.0/bin:/opt/homebrew/opt/ruby/bin:$PATH LANG=en_US.UTF-8
fastlane ios beta        # cap:sync, signs with a distribution cert, uploads to TestFlight
```

`fastlane/Fastfile` bumps the build number from the latest TestFlight build and restores the Xcode project
files afterwards, so the working tree stays clean. `fastlane ios metadata` and `fastlane ios release` overwrite
listing text and screenshots in App Store Connect; the listing is currently managed by hand there, so do not run
them without checking.

## Incident: build 4 crashed at launch on iOS 27 (fixed in build 5)

- **Symptom:** TestFlight build crashed immediately on an iPhone running iOS 27.2.
- **Cause:** apps built with the iOS 27 SDK are terminated at launch unless they adopt the UIScene lifecycle
  (crash frame `___UIApplicationEvaluateRuntimeIssueForNoSceneLifecycleAdoption`, `EXC_BREAKPOINT`). The
  Capacitor 8.4.1 template only had an AppDelegate.
- **Fix:** `SceneDelegate` in `ios/App/App/AppDelegate.swift` (forwards to Capacitor's `SceneDelegateProxy`),
  `UIApplicationSceneManifest` in `Info.plist` (replaces `UIMainStoryboardFile`), and Capacitor upgraded to 8.6.3.
- **Second bug found while testing:** on iOS 27.2 the 8.4.1 web bridge called `prompt()` at startup, and WebKit
  blanked the page ("Making the view blank because of a JS prompt before the first paint"), leaving a white
  screen. Capacitor 8.6.3 no longer does this.
- **Lesson:** test Release builds on an iOS 27 simulator before uploading. It reproduced the crash exactly:

```bash
xcodebuild -project ios/App/App.xcodeproj -scheme App -configuration Release -sdk iphonesimulator \
  -destination 'platform=iOS Simulator,name=iPhone 17,OS=27.2' CODE_SIGNING_ALLOWED=NO build
```

If `xcodebuild` hangs at "Resolve Package Graph", use a fresh `-derivedDataPath`.

## Getting crash reports from TestFlight testers

Reports appear in App Store Connect under TestFlight > Crashes and in Xcode's Organizer (testers must tap
"Share" on the crash prompt). To download them:

```bash
ruby scripts/asc_crash_logs.rb /some/output/dir
```

On a device, the same logs are under Settings > Privacy & Security > Analytics & Improvements > Analytics Data.

## App Review (Guideline 2.1, information needed)

The response text and recording script are in `app-review-notes.md`.
