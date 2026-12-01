# FocusTimerCore

A small Swift package for countdown-based focus sessions. It models start, pause,
resume, completion, and reset without scheduling callbacks. It uses the same
deadline-and-remaining-time approach as the Focus app, but is a standalone
implementation, not the App Store build.

```swift
import Foundation
import FocusTimerCore

var timer = SessionTimer()
timer.start(seconds: 25 * 60, at: ProcessInfo.processInfo.systemUptime)
let remaining = timer.remaining(at: ProcessInfo.processInfo.systemUptime)
```

Pass timestamps from the same monotonic clock. Use your own UI refresh mechanism.
This library does not include notifications, storage, analytics, or app blocking.

Run the deterministic tests with `swift test` (Swift 5.9+).
