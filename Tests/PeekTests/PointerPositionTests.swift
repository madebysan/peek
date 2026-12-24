import XCTest
@testable import Peek

final class PointerPositionTests: XCTestCase {
    private let main = NSRect(x: 0, y: 0, width: 2560, height: 1440)

    /// Where NSEvent.mouseLocation puts a pointer: display coordinates run down from the top of
    /// the main screen, AppKit's run up from its bottom.
    private func appKitPoint(x: CGFloat, fromTop: CGFloat) -> NSPoint {
        NSPoint(x: x, y: main.maxY - fromTop)
    }

    /// Indexes of the screens that open the circle for this pointer.
    private func screens(_ frames: [NSRect], showing point: NSPoint) -> [Int] {
        frames.indices.filter { AppDelegate.pointerPosition(point, on: frames[$0]).isOnScreen }
    }

    func testPointerPushedToEachEdgeAndCornerStaysOnTheScreen() {
        let justInside: CGFloat = 1.0 / 256
        for x in [0, 1280, main.width - justInside] {
            for fromTop in [0, 720, main.height - justInside] {
                XCTAssertEqual(screens([main], showing: appKitPoint(x: x, fromTop: fromTop)), [0], "x \(x), \(fromTop) from the top")
            }
        }
    }

    func testTopRowIsLocalToItsScreen() {
        let pointer = AppDelegate.pointerPosition(NSPoint(x: -1000, y: 1500), on: NSRect(x: -1920, y: 420, width: 1920, height: 1080))
        XCTAssertEqual(pointer.x, 920)
        XCTAssertEqual(pointer.y, 1080)
        XCTAssertTrue(pointer.isOnScreen)
    }

    func testStackedScreensOpenOneCircleOnTheRightScreen() {
        // A smaller display above the main one, shifted right, and one below it, shifted left.
        let frames = [main, NSRect(x: 320, y: 1440, width: 1920, height: 1080), NSRect(x: -200, y: -900, width: 1440, height: 900)]
        XCTAssertEqual(screens(frames, showing: appKitPoint(x: 1000, fromTop: 0)), [0], "top row of the main screen")
        XCTAssertEqual(screens(frames, showing: appKitPoint(x: 1000, fromTop: -1)), [1], "bottom row of the upper screen")
        XCTAssertEqual(screens(frames, showing: appKitPoint(x: 1000, fromTop: -1080)), [1], "top row of the upper screen")
        XCTAssertEqual(screens(frames, showing: appKitPoint(x: 1000, fromTop: 1439)), [0], "bottom row of the main screen")
        XCTAssertEqual(screens(frames, showing: appKitPoint(x: 1000, fromTop: 1440)), [2], "top row of the lower screen")
        XCTAssertEqual(screens(frames, showing: appKitPoint(x: 100, fromTop: 0)), [0], "main screen, beside the upper one")
    }

    func testSideBySideScreensOpenOneCircleOnTheRightScreen() {
        let frames = [main, NSRect(x: 2560, y: 360, width: 1512, height: 982), NSRect(x: -1080, y: -200, width: 1080, height: 1920)]
        XCTAssertEqual(screens(frames, showing: NSPoint(x: 2559.99, y: 700)), [0])
        XCTAssertEqual(screens(frames, showing: NSPoint(x: 2560, y: 700)), [1])
        XCTAssertEqual(screens(frames, showing: NSPoint(x: 3000, y: 1342)), [1], "top row of a shorter screen")
        XCTAssertEqual(screens(frames, showing: NSPoint(x: -0.01, y: 1720)), [2], "top row of a taller screen")
        XCTAssertEqual(screens(frames, showing: NSPoint(x: 0, y: 1440)), [0])
    }
}
