import XCTest
@testable import SIMUnlockGuide

final class UnlockStatusTests: XCTestCase {
    func testStatusProgressesOnlyAfterEachConfirmationStep() {
        XCTAssertEqual(UnlockStatus.locked.next, .requestSubmitted)
        XCTAssertEqual(UnlockStatus.requestSubmitted.next, .userReportedUnlocked)
        XCTAssertNil(UnlockStatus.userReportedUnlocked.next)
    }

    func testUnlockedStateIsExplicitlyUserReported() {
        XCTAssertEqual(UnlockStatus.userReportedUnlocked.title, "Unlocked (user-reported)")
        XCTAssertTrue(UnlockStatus.userReportedUnlocked.explanation.contains("cannot verify"))
    }
}
