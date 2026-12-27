# NotchKit

Show a temporary status panel at the top of a Mac display while typing in another app. Built with AppKit and SwiftUI, without third-party dependencies.

## Try it in six seconds

On macOS 13 or later with Xcode 15 or newer, clone this repository and run the following in its root.

```sh
swift run NotchDemo
swift test
```

Ready → Listening → Done. The demo exits on its own. Listening is simulated. No microphone, accessibility permission or network connection is needed.

## Add it to an app

In Xcode, add the Swift package at https://github.com/Rizzo567/notch-kit.git and select the NotchKit library. Keep the panel alive in your controller.

```swift
import AppKit
import SwiftUI
import NotchKit

@MainActor final class RecorderHUD {
    private let overlay = NotchPanel()

    func update(listening: Bool) {
        guard let screen = NSScreen.main else { return }
        overlay.show(on: screen, expanded: listening) {
            Label(listening ? "Listening" : "Ready", systemImage: "waveform")
        }
    }

    func dismiss() { overlay.hide() }
}
```

## Why a panel?

A dictation indicator that becomes the key window risks taking focus from the destination. This panel is nonactivating and ignores mouse events. Content starts below the screen’s top safe area. On an external display without a cutout the panel occupies the menu bar, so use it briefly.

The frame is calculated in global screen coordinates. Using only the screen width would place a panel on the wrong monitor when an external display sits to the left of the primary display. [Four geometry tests](Tests/NotchKitTests/LayoutTests.swift) cover this case, expansion, a small display and a display without a notch. They do not test physical hardware. Call show again after a display change. The demo does not track those changes.

Independent educational implementation by Manuel Rizzo. [Hearly product demo](https://github.com/Rizzo567/hearly) · MIT
