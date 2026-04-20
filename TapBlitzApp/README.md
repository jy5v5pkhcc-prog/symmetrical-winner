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
- Uses only first-party Apple frameworks (`SwiftUI`, `Combine`).
- Includes haptics, sound toggle, high score persistence, and polished UI.

## Run locally (Xcode)
1. Create a new **iOS App** project in Xcode named `TapBlitzApp`.
2. Replace the generated app files with the Swift files in `TapBlitzApp/`.
3. Set deployment target to iOS 17+ (or update APIs for lower versions).
4. Build and run on a simulator/device.

## App Store readiness checklist (same night)
- [ ] Add app icons and launch screen assets.
- [ ] Fill in Privacy Nutrition Label (no data collection if unchanged).
- [ ] Create screenshots from iPhone simulator.
- [ ] Add metadata + age rating in App Store Connect.
- [ ] Archive and submit for review.

## Notes
This repo intentionally keeps scope tight so you can customize art/audio quickly before submission.
