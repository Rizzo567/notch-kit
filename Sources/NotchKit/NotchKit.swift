import SwiftUI
import AppKit

public enum TopEdge {
    /// Screen coordinates use a lower-left origin, including on secondary displays.
    public static func frame(on screen: CGRect, cutoutHeight: CGFloat,
                             expanded: Bool, width: CGFloat = 340) -> CGRect {
        let w = min(screen.width, expanded ? max(220, width) : 220)
        let h = min(screen.height, max(0, cutoutHeight) + (expanded ? 88 : 30))
        return CGRect(x: screen.midX - w / 2, y: screen.maxY - h, width: w, height: h)
    }
}

/// Keep a strong reference for the lifetime of the overlay.
@MainActor public final class NotchPanel {
    private let panel: NSPanel
    private var expanded = false
    public init() {
        panel = NSPanel(contentRect: .zero, styleMask: [.borderless, .nonactivatingPanel],
                        backing: .buffered, defer: false)
        panel.backgroundColor = .clear
        panel.isOpaque = false
        panel.level = .statusBar
        panel.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary]
        panel.ignoresMouseEvents = true
        panel.isReleasedWhenClosed = false
    }

    /// Call again after a display change. Content sits below the camera housing.
    public func show<Content: View>(on screen: NSScreen, expanded: Bool,
                                   @ViewBuilder content: () -> Content) {
        let inset = screen.safeAreaInsets.top
        let rect = TopEdge.frame(on: screen.frame, cutoutHeight: inset, expanded: expanded)
        let animate = panel.isVisible && self.expanded != expanded &&
            !NSWorkspace.shared.accessibilityDisplayShouldReduceMotion
        self.expanded = expanded
        let body = content().foregroundStyle(.white)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .padding(.top, inset).background(Color.black)
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        panel.contentView = NSHostingView(rootView: body)
        panel.setFrame(rect, display: true, animate: animate)
        panel.orderFrontRegardless()
    }

    public func hide() { panel.orderOut(nil) }
}
