# iOS Live Activities & Dynamic Island Xcode Setup Guide

This guide outlines the permanent steps to integrate iOS Live Activities (ActivityKit) and Dynamic Island into a Flutter application, including resolving common Xcode compiler and dependency bugs.

---

## 1. Prerequisites & Config

Before adding any native files, ensure the following configurations are set in the `ios/` folder:

### Enable Live Activities in `Info.plist`
In `ios/Runner/Info.plist`, add the following key-value pair inside the `<dict>` block:
```xml
<key>NSSupportsLiveActivities</key>
<true/>
```

### Bump Deployment Target
Live Activities require **iOS 16.1+** (iOS 16.2+ is recommended for the updated ActivityContent APIs).
1. Open `Runner.xcworkspace` in Xcode.
2. Select the **Runner** project in the navigator → **Build Settings** → set **iOS Deployment Target** (under Deployment Info) to **16.2**.
3. In `ios/Podfile`, uncomment and set:
   ```ruby
   platform :ios, '16.2'
   ```

---

## 2. Adding the Widget Extension Target in Xcode

1. In Xcode, click **File → New → Target...**
2. Select **Widget Extension** under iOS. Click **Next**.
3. Set the options:
   - **Product Name**: `KycLiveActivity`
   - ✅ **Include Live Activity** (Make sure this is checked)
   - ❌ **Uncheck** *Include Configuration App Intent* (not needed for dynamic/real-time streaming updates)
4. Click **Finish** and **Activate** the scheme when prompted.

---

## 3. Creating & Linking Files

To prevent the compiler from including Flutter dependencies in the Widget Extension (which causes compilation errors), organize files as follows:

| Directory | Target Membership | Purpose |
| :--- | :--- | :--- |
| `ios/Shared/KycVerificationAttributes.swift` | Checked for **both** `Runner` and `KycLiveActivity` | Defines static attributes and dynamic content state structures. |
| `ios/KycLiveActivity/*.swift` | Checked for **only** `KycLiveActivity` | UI Widget views (SwiftUI) and WidgetBundle entry point. |
| `ios/Runner/KycActivityManager.swift` | Checked for **only** `Runner` | Manages ActivityKit lifecycles (start, update, end). |
| `ios/Runner/FlutterMethodChannelHandler.swift` | Checked for **only** `Runner` | Receives and routes MethodChannel messages from Dart. |

*Tip: If you delete the auto-generated templates in Xcode, right-click the group in the file tree and choose **Add Files to...** to re-add your custom files.*

---

## 4. Key Implementation Details

### Shared Attributes (`KycVerificationAttributes.swift`)
Conforms to `ActivityAttributes`. Separates unchanging descriptors from dynamically changing progress details:
```swift
import ActivityKit
import Foundation

struct KycVerificationAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        var currentStep: String
        var stepIndex: Int
        var totalSteps: Int
        var stepLabel: String
        var estimatedSecondsRemaining: Int
        var isComplete: Bool
        var isApproved: Bool?
    }

    var userName: String
    var idType: String
    var sessionId: String
}
```

### AppDelegate Integration (`AppDelegate.swift`)
Wired in `didInitializeImplicitFlutterEngine` using a plugin registrar to safely retrieve the binary messenger:
```swift
import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private var methodChannelHandler: FlutterMethodChannelHandler?

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    
    // Safely unwrap registrar to instantiate MethodChannel
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "KycVerifyPlugin") {
      methodChannelHandler = FlutterMethodChannelHandler(messenger: registrar.messenger())
    }
  }
}
```

---

## 5. Troubleshooting & Critical Bugs

### 1. Xcode Dependency Cycle Error (Runner Thin Binary vs Embed Extensions)
If the project fails to build with:
> *Cycle inside Runner; building could produce unreliable results. This usually can be resolved by moving the shell script phase 'Thin Binary' so that it runs before the build phase that depends on its outputs.*

**Solution**:
1. Open `Runner.xcworkspace` in Xcode.
2. Select **Runner** under targets → **Build Phases**.
3. Find **Embed Foundation Extensions** and drag it so that it is positioned **before** **Thin Binary**.

### 2. CocoaPods Crash (Unable to find compatibility version string `70`)
If `pod install` fails with `ArgumentError - [Xcodeproj] Unable to find compatibility version string for object version 70`, CocoaPods does not yet support Xcode 16's project format.

**Solution**:
Open `ios/Runner.xcodeproj/project.pbxproj` and change `objectVersion = 70;` (or `72`) back to `56`:
```diff
-	objectVersion = 70;
+	objectVersion = 56;
```
This forces Xcode to write the project file in an Xcode 15-compatible format, allowing CocoaPods to run successfully.
