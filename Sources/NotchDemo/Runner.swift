import AppKit
import SwiftUI
import NotchKit

@MainActor final class Demo: NSObject, NSApplicationDelegate {
    let overlay = NotchPanel()
    func applicationDidFinishLaunching(_ notification: Notification) {
        Task { @MainActor in
            guard let display = NSScreen.main else { NSApp.terminate(nil); return }
            for (label, icon, wide) in [("Ready", "mic", false), ("Listening · simulation", "waveform", true), ("Done", "checkmark", false)] {
                overlay.show(on: display, expanded: wide) {
                    Label(label, systemImage: icon).font(.headline)
                }
                try? await Task.sleep(nanoseconds: 1_800_000_000)
            }
            overlay.hide()
            NSApp.terminate(nil)
        }
    }
}
@main struct Runner { @MainActor static func main() {
let app = NSApplication.shared
let demo = Demo()
app.setActivationPolicy(.accessory)
app.delegate = demo
app.run()
}}
