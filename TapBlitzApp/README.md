# TapBlitz ⚡️

TapBlitz is a lightweight, App-Store-friendly iOS game built with SwiftUI.

## Game loop
- You have **30 seconds**.
- A colored target appears at random positions.
- Tap the target as quickly as possible to score points and build a combo.
- Misses break your combo.
- Beat your personal best and challenge friends.

## Why this can ship quickly
- Single-screen game with no backend dependencies.
- Uses only first-party Apple frameworks (`SwiftUI`, `Combine`, `AVFoundation`).
- Includes haptics, sound toggle, high score persistence, and polished UI.

## Run locally (Xcode)
1. Create a new **iOS App** project in Xcode named `TapBlitzApp`.
2. Replace the generated app files with the Swift files in `TapBlitzApp/`.
3. Set deployment target to iOS 17+ (or update APIs for lower versions).
4. Build and run on a simulator/device.

## How to test the app

### 1) Functional checklist (quick)
- Launch app: verify title screen appears with `Best` score label.
- Tap **Start Game**: verify timer starts at 30 and counts down.
- Tap target repeatedly: verify score increases and combo grows.
- Tap background (miss): verify combo resets.
- Let timer hit 0: verify result sheet appears.
- Tap **Play Again**: verify new run starts cleanly.
- Toggle **Sound On/Off**: verify feedback changes accordingly.
- Finish with a new high score: relaunch app and verify score persists.

### 2) Device matrix (minimum)
- iPhone SE (small layout)
- iPhone 15 / 16 class device (modern layout)
- One physical iPhone (haptics + performance sanity check)

### 3) Pre-release quality checks
- Run once in Airplane Mode (no network assumptions).
- Confirm no crashes after 5 consecutive games.
- Check battery/heat for ~10 minutes of gameplay.
- Confirm all buttons are tappable with Dynamic Type set larger.

## How to post it to the App Store

### A) Prepare app in Xcode
1. Set unique **Bundle Identifier** (e.g. `com.yourstudio.tapblitz`).
2. Set **Version** (e.g. `1.0`) and **Build** (e.g. `1`).
3. Add app icons in `Assets.xcassets` (all required iPhone sizes).
4. Set signing team and ensure automatic signing is green.
5. In **Product → Archive**, create a release archive.
6. In Organizer, click **Distribute App → App Store Connect → Upload**.

### B) Configure App Store Connect
1. Create a new app record with the same bundle identifier.
2. Fill metadata:
   - App name: TapBlitz
   - Subtitle and description
   - Keywords and support URL
   - Age rating questionnaire
3. Add privacy answers (likely "Data Not Collected" if unchanged).
4. Upload screenshots from required device sizes.
5. Select the uploaded build under the version page.

### C) Submit
1. Complete export compliance + content rights prompts.
2. Add reviewer notes (e.g. "No login required. Tap Start Game to play.").
3. Click **Submit for Review**.
4. Optionally release manually after approval.

## Same-night submission checklist
- [ ] Icons and screenshots are complete.
- [ ] Build uploads successfully to App Store Connect.
- [ ] Metadata + privacy + age rating completed.
- [ ] Build selected for version 1.0.
- [ ] Review notes added.
- [ ] Submitted for review.

## Notes
This repo intentionally keeps scope tight so you can customize art/audio quickly before submission.
