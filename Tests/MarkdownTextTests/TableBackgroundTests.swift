//
//  Copyright (c) Microsoft Corporation. All rights reserved.
//  Licensed under the MIT License. See LICENSE in the project root for license information.
//

import SwiftStreamingMarkdown
import SwiftUI
import XCTest

final class TableBackgroundTests: XCTestCase {
  func testExistingTableStylesKeepTransparentRows() {
    XCTAssertEqual(MarkdownRenderConfig.defaultTableStyle.backgroundColor, .clear)
  }

  func testGridFillIsIndependentOfHeaderFill() {
    let original = MarkdownRenderConfig.defaultTableStyle
    let style = MarkdownRenderConfig.MarkdownTableTextStyle(
      textFonts: original.textFonts,
      headerTextColor: original.headerTextColor,
      regularTextColor: original.regularTextColor,
      headerBackgroundColor: .blue,
      borderColor: original.borderColor,
      actionButtonColor: original.actionButtonColor,
      backgroundColor: .gray
    )

    let config = MarkdownRenderConfig(tableStyle: style)
    XCTAssertEqual(config.tableStyle.backgroundColor, .gray)
    XCTAssertEqual(config.tableStyle.headerBackgroundColor, .blue)
  }
}
