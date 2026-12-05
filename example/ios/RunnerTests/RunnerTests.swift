import Flutter
import XCTest
import flutter_nvecta_ads_tracker

class RunnerTests: XCTestCase {
  func testUnknownMethodReturnsNotImplemented() {
    let plugin = NvectaAdsTrackerPlugin()
    let call = FlutterMethodCall(methodName: "unknownMethod", arguments: nil)
    let reply = expectation(description: "The plugin replies to an unknown method")
    reply.assertForOverFulfill = true

    plugin.handle(call) { result in
      XCTAssertTrue((result as? NSObject) === FlutterMethodNotImplemented)
      reply.fulfill()
    }
    waitForExpectations(timeout: 1)
  }
}
