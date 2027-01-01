//
//  LaurelUITestsLaunchTests.swift
//  LaurelUITests
//
//  Created by 张鸿燊 on 2/2/2024.
//

import XCTest

nonisolated final class LaurelUITestsLaunchTests: XCTestCase {

    override class var runsForEachTargetApplicationUIConfiguration: Bool {
        true
    }

    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    @MainActor
    func testLaunch() throws {
        let app = XCUIApplication()
        app.launch()

        // Insert steps here to perform after app launch but before taking a screenshot,
        // such as logging into a test account or navigating somewhere in the app

        let attachment = XCTAttachment(screenshot: app.screenshot())
        attachment.name = "Launch Screen"
//        attachment.title = "Launch Screen"
        attachment.lifetime = .keepAlways
        add(attachment)
    }
}
