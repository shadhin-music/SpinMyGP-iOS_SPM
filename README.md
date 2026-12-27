[![License](https://img.shields.io/github/license/shadhin-music/SpinMyGP-iOS_SPM)](https://github.com/shadhin-music/SpinMyGP-iOS_SPM/blob/main/LICENSE)
[![Platforms](https://img.shields.io/badge/Platform-iOS%2015%2B-blue.svg)](#requirements)
[![Swift](https://img.shields.io/badge/Swift-5.9%2B-orange.svg)](#requirements)
[![Version](https://img.shields.io/badge/Version-1.0.2-brightgreen.svg)](https://github.com/shadhin-music/SpinMyGP-iOS_SPM/releases)

# 📘 SpinMyGP iOS SDK

**SpinMyGP** provides the Spin to Win experience for Grameenphone iOS applications. The SDK is distributed through Swift Package Manager (SPM) for seamless integration into your iOS application.

## 📄 Table of Contents

1. Overview
2. Features
3. Requirements
4. Installation
5. Quick Start
6. Language Configuration
7. Delegate & Event Handling
8. Token Expiration Handling
9. Important Notes
10. Support
11. License

## 🚀 Overview

SpinMyGP is an iOS SDK that allows applications to integrate the Spin to Win experience. It provides a simple interface to launch the experience, receive user interaction callbacks, handle spin results, and manage token expiration.

**Current Version:** `1.1.0`

## ✨ Features

- Easy integration using Swift Package Manager
- Spin to Win experience integration
- JWT-based authentication
- Automatic MSISDN extraction from JWT
- Delegate-based event handling
- Spin result callbacks
- Token expiration handling
- English and Bangla language support
- Automatic custom font registration

## 🧱 Requirements

| Requirement | Minimum Version |
|---|---|
| iOS | 15.0+ |
| Swift | 5.9+ |
| Xcode | 15.0+ |

## 📦 Installation

### Swift Package Manager (SPM)

**Using Xcode:**

1. Open your iOS project in Xcode.
2. Navigate to **File → Add Package Dependencies**.
3. Enter the repository URL:

```text
https://github.com/shadhin-music/SpinMyGP-iOS_SPM
```

4. Configure the dependency:
   - **Dependency Rule:** Up to Next Major Version
   - **Version:** `1.0.2`
5. Click **Add Package**.
6. Select the `SpinMyGP` product and add it to your application target.

Xcode will automatically download the package and resolve its dependencies.

No manual framework embedding is required when using SPM.

## ⚡ Quick Start

### Step 1: Import the SDK

```swift
import UIKit
import SpinMyGP
```

### Step 2: Configure the Delegate & Set Environment 

Set the delegate before launching the SDK.

```swift
SpinMyGPManager.shared.delegate = self
SpinMyGPManager.shared.setEnvironment(.production)
```

### Step 3: Set Language

Configure the preferred language before starting the experience.

```swift
// English
SpinMyGPManager.shared.setLanguage("en")

// Bangla
SpinMyGPManager.shared.setLanguage("bn")
```

### Step 4: Launch SpinMyGP

Pass a valid JWT token and the presenting view controller.

```swift
SpinMyGPManager.shared.start(
    token: "<YOUR_JWT_TOKEN>",
    from: self
)
```

The SDK automatically extracts the user's MSISDN from the JWT token.

## 🔔 Delegate & Event Handling

Conform to `SpinMyGPDelegate` to receive SDK events and user interactions.

```swift
extension ViewController: SpinMyGPDelegate {

    func spinMyGP(didReceive event: SpinMyGPEvent) {
        switch event {

        case .spinResult(let reward):
            debugPrint(reward.rewardName)   // "50 GP Points"
            debugPrint(reward.rewardType)   // .gpPoints
            debugPrint(reward.code)         // product code from API
            debugPrint(reward.sliceLabel)   // short name shown on wheel
            debugPrint(reward.iconUrl)      // remote icon URL
            debugPrint(reward.segmentId)

        case .spinButtonTapped:
            debugPrint("Spin button tapped")

        case .notifyMeTapped:
            debugPrint("Notify Me tapped")

        case .notificationEnabled:
            debugPrint("Notifications enabled")

        case .soundButtonTapped:
            debugPrint("Sound setting changed")

        case .segmentTapped(let index, let title):
            debugPrint("Selected tab: \(title), index: \(index)")

        case .viewDetailsTapped(let rewardType):
            debugPrint("View Details: \(rewardType)")

        case .dismissed:
            debugPrint("SpinMyGP dismissed")
        }
    }
}
```

### Available Events

| Event | Description |
|---|---|
| `spinResult` | Returns the reward details |
| `spinButtonTapped` | Spin button interaction |
| `notifyMeTapped` | Notify Me interaction |
| `notificationEnabled` | Notification enabled |
| `soundButtonTapped` | Sound setting interaction |
| `segmentTapped` | Returns selected segment index and title |
| `viewDetailsTapped` | Returns the selected reward type |
| `dismissed` | SDK experience dismissed |

## 🔐 Token Expiration Handling

The SDK calls `spinMyGPTokenExpired()` when the server responds with HTTP `401`.

Override this method to request a fresh JWT token from your backend and restart the experience.

```swift
extension ViewController: SpinMyGPDelegate {

    func spinMyGPTokenExpired() {
        fetchNewToken { newToken in
            DispatchQueue.main.async {
                SpinMyGPManager.shared.start(
                    token: newToken,
                    from: self
                )
            }
        }
    }
}
```

**Note:** `fetchNewToken()` must be implemented by the integrating application.

## ⚠️ Important Notes

- Configure the delegate before calling `start()`.
- Set the preferred language before launching the SDK.
- The JWT token must contain a valid `msisdn`.
- MSISDN extraction is handled automatically by the SDK.
- Fetch a fresh JWT token when token expiration occurs.
- Custom fonts are registered automatically on first launch.
- Ensure the presenting view controller is active when calling `start()`.

## 📬 Support

For integration support or technical assistance:

- **Email:** motalab@cloud7bd.com
- **Phone:** [+880 1750873525](tel:+8801750873525)

## 📄 License

MIT License.
