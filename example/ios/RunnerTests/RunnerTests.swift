import Flutter
import UIKit
import XCTest


@testable import card_management_sdk

// Unit tests for the Swift portion of this plugin's implementation.
//
// See https://developer.apple.com/documentation/xctest for more information about using XCTest.

class RunnerTests: XCTestCase {

  func testUnknownMethodReturnsNotImplemented() {
    let plugin = CardManagementSdkPlugin()

    let call = FlutterMethodCall(methodName: "unknownMethod", arguments: nil)

    let resultExpectation = expectation(description: "result block must be called.")
    plugin.handle(call) { result in
      XCTAssertTrue((result as? NSObject) === FlutterMethodNotImplemented)
      resultExpectation.fulfill()
    }
    waitForExpectations(timeout: 1)
  }

  func testPinStatusResultReturnsStatusOnSuccess() {
    let result = CardManagementSdkPlugin.pinStatusResult(successMessage: "OK", error: nil)

    XCTAssertEqual(result as? [String: String], ["status": "OK"])
  }

  func testPinStatusResultReturnsNativeError() {
    let error = FlutterError(code: "NETWORK_ERROR", message: "Network Error", details: nil)

    let result = CardManagementSdkPlugin.pinStatusResult(successMessage: nil, error: error)

    XCTAssertTrue((result as? FlutterError) === error)
  }

  func testPinStatusResultPrefersNativeErrorOverSuccess() {
    let error = FlutterError(code: "GENERAL_ERROR", message: "SDK General Error", details: nil)

    let result = CardManagementSdkPlugin.pinStatusResult(successMessage: "OK", error: error)

    XCTAssertTrue((result as? FlutterError) === error)
  }

  func testPinStatusResultFailsWithoutSuccessOrError() throws {
    let result = CardManagementSdkPlugin.pinStatusResult(successMessage: nil, error: nil)

    let error = try XCTUnwrap(result as? FlutterError)
    XCTAssertEqual(error.code, "INVALID_RESPONSE")
    XCTAssertEqual(error.message, "Missing success result in response")
    XCTAssertNil(error.details)
  }

  func testPinResultReturnsPinOnSuccess() {
    let result = CardManagementSdkPlugin.pinResult("test-pin-value", error: nil)

    XCTAssertEqual(result as? String, "test-pin-value")
  }

  func testPinResultReturnsNativeError() {
    let error = FlutterError(code: "NETWORK_ERROR", message: "Network Error", details: nil)

    let result = CardManagementSdkPlugin.pinResult(nil, error: error)

    XCTAssertTrue((result as? FlutterError) === error)
  }

  func testPinResultFailsWithoutPinOrError() throws {
    let result = CardManagementSdkPlugin.pinResult(nil, error: nil)

    let error = try XCTUnwrap(result as? FlutterError)
    XCTAssertEqual(error.code, "INVALID_RESPONSE")
    XCTAssertEqual(error.message, "Missing PIN in response")
    XCTAssertNil(error.details)
  }

}
