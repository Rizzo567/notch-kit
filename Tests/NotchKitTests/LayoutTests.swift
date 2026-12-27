import XCTest
@testable import NotchKit

final class LayoutTests: XCTestCase {
    let display = CGRect(x: -1440, y: 120, width: 1440, height: 900)
    func testSecondaryDisplay() {
        let f = TopEdge.frame(on: display, cutoutHeight: 32, expanded: true)
        XCTAssertEqual(f.midX, -720)
        XCTAssertEqual(f.maxY, 1020)
        XCTAssertEqual(f.height, 120)
    }
    func testNoCutout() {
        let f = TopEdge.frame(on: display, cutoutHeight: 0, expanded: false)
        XCTAssertEqual(f.size, CGSize(width: 220, height: 30))
    }
    func testClamping() {
        let tiny = CGRect(x: 0, y: 0, width: 160, height: 60)
        XCTAssertEqual(TopEdge.frame(on: tiny, cutoutHeight: 10, expanded: true), tiny)
    }
    func testExpansionKeepsTopEdge() {
        let a = TopEdge.frame(on: display, cutoutHeight: 32, expanded: false)
        let b = TopEdge.frame(on: display, cutoutHeight: 32, expanded: true)
        XCTAssertEqual(a.maxY, b.maxY)
        XCTAssertGreaterThan(b.width, a.width)
    }
}
