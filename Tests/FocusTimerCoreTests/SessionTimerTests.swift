import XCTest
@testable import FocusTimerCore

final class SessionTimerTests: XCTestCase {
    func testPauseAndResumeDoNotCountPausedTime() {
        var timer = SessionTimer()
        XCTAssertTrue(timer.start(seconds: 60, at: 100))
        timer.pause(at: 115)
        XCTAssertEqual(timer.remaining(at: 200), 45)
        timer.resume(at: 210)
        XCTAssertEqual(timer.remaining(at: 225), 30)
        XCTAssertEqual(timer.remaining(at: 300), 0)
    }

    func testCompletedSessionCannotBeResumed() {
        var timer = SessionTimer()
        timer.start(seconds: 5, at: 100)
        timer.pause(at: 120)
        timer.resume(at: 130)
        XCTAssertEqual(timer.remaining(at: 131), 0)
    }

    func testInvalidInputAndReset() {
        var timer = SessionTimer()
        XCTAssertNil(timer.remaining(at: 0))
        XCTAssertTrue(timer.start(seconds: 10, at: 100))
        XCTAssertFalse(timer.start(seconds: .infinity, at: 101))
        XCTAssertFalse(timer.start(seconds: 0, at: 101))
        XCTAssertNil(timer.remaining(at: .nan))
        XCTAssertEqual(timer.remaining(at: 105), 5)
        timer.reset()
        XCTAssertNil(timer.remaining(at: 105))
    }
}
