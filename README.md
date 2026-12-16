# SIM Unlock Guide

A small native SwiftUI app that guides users through requesting an authorized SIM unlock from their carrier.

## Requirements

- Xcode 15 or later
- iOS 16 or later

## Build and run

Open `SIMUnlockGuide.xcodeproj` in Xcode, choose an iPhone simulator or device, and run the `SIMUnlockGuide` scheme. Run the unit tests with **Product → Test**.

## Important limitation

The app does not unlock or inspect an iPhone's carrier/SIM lock. Only the carrier can authorize and process the unlock. The app's “Unlocked (user-reported)” status is a local reminder that the user says their carrier confirmed completion; it is not device verification.
