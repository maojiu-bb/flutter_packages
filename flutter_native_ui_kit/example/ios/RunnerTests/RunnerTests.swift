import Flutter
import UIKit
import XCTest


@testable import flutter_native_ui_kit

// This demonstrates a simple unit test of the Swift portion of this plugin's implementation.
//
// See https://developer.apple.com/documentation/xctest for more information about using XCTest.

class RunnerTests: XCTestCase {

  @MainActor
  func testActionSheetWithNullCancelText() throws {
    let presenter = try XCTUnwrap(UIApplication.shared.topViewController())
    let call = FlutterMethodCall(methodName: MethodName.NATIVE_ACTION_SHEET, arguments: [
      "title": "Options",
      "cancelText": NSNull(),
      "cells": [["key": "edit", "label": "Edit"]]
    ])

    NativeActionSheetView().handle(call) { result in
      XCTAssertFalse(result is FlutterError)
    }
    let sheet = try XCTUnwrap(presenter.presentedViewController as? UIAlertController)
    defer { dismissAfterPresentation(sheet) }
    XCTAssertEqual(sheet.preferredStyle, .actionSheet)
    XCTAssertEqual(sheet.actions.map(\.title), ["Edit", "Cancel"])
    XCTAssertEqual(sheet.actions.last?.style, .cancel)
    if UIDevice.current.userInterfaceIdiom == .pad {
      XCTAssertTrue(sheet.popoverPresentationController?.sourceView === presenter.view)
    }
  }

  @MainActor
  func testAlertWithNoButtonTitles() throws {
    try checkAlert(arguments: ["title": "Done"], title: "Confirm", style: .default)
  }

  @MainActor
  func testCancelOnlyAlert() throws {
    try checkAlert(arguments: ["title": "Done", "cancelText": "Back"], title: "Back", style: .cancel)
  }

  @MainActor
  private func checkAlert(arguments: [String: Any], title: String, style: UIAlertAction.Style) throws {
    let presenter = try XCTUnwrap(UIApplication.shared.topViewController())
    let call = FlutterMethodCall(methodName: MethodName.NATIVE_ALERT, arguments: arguments)
    NativeAlertView().handle(call) { result in
      XCTAssertFalse(result is FlutterError)
    }
    let alert = try XCTUnwrap(presenter.presentedViewController as? UIAlertController)
    defer { dismissAfterPresentation(alert) }
    XCTAssertEqual(alert.actions.count, 1)
    XCTAssertEqual(alert.actions.first?.title, title)
    XCTAssertEqual(alert.actions.first?.style, style)
  }

  @MainActor
  private func dismissAfterPresentation(_ dialog: UIAlertController) {
    // UIKit ignores dismissal requests during presentation, even with animations disabled.
    let dismissed = expectation(description: "Dialog dismissed")
    let dismiss = {
      dialog.dismiss(animated: false) { dismissed.fulfill() }
    }
    if let transition = dialog.transitionCoordinator {
      transition.animate(alongsideTransition: nil) { _ in dismiss() }
    } else {
      dismiss()
    }
    wait(for: [dismissed], timeout: 5)
  }

  func testGetPlatformVersion() {
    let plugin = FlutterNativeUiKitPlugin()

    let call = FlutterMethodCall(methodName: "getPlatformVersion", arguments: [])

    let resultExpectation = expectation(description: "result block must be called.")
    plugin.handle(call) { result in
      XCTAssertEqual(result as! String, "iOS " + UIDevice.current.systemVersion)
      resultExpectation.fulfill()
    }
    waitForExpectations(timeout: 1)
  }

}
