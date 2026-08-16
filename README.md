# KYC Live Activity Identity Verification

An iOS implementation of Live Activities and Dynamic Island designed for real-time Know Your Customer (KYC) identity verification tracking. This project demonstrates how users can monitor their document review, facial biometrics processing, or background check status directly from their Lock Screen or Dynamic Island without constantly opening the app.

## Features

1. Dynamic Island Integration: View verification progress pills and compact/expanded status updates at a glance.

2. Lock Screen Widget: Real-time visual progress bar tracking verification milestones (e.g., Document Uploaded -> Processing -> Approved/Failed).

3. ActivityKit Implementation: Complete lifecycle management (start, update, and end activities) using modern SwiftUI and Swift concurrency.

4. State Simulation: Built-in triggers to simulate backend KYC verification status changes.

## Requirements

- iOS: 16.1 or later (Required for Live Activities support)
- Xcode: 14.2 / 15.x or later
- Swift: 5.7+
- Device: Physical iPhone running iOS 16.1+ (Dynamic Island features require iPhone 14 Pro or newer; Lock Screen updates work on all supported iOS 16.1 devices)

## License

This project is open-source and available under the MIT License.

If you'd like, let me know:
1. Do you need help adding Remote Push Notifications to update this Live Activity from a backend server?
2. Would you like me to adjust the SwiftUI layout code for the Dynamic Island presentation?

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
