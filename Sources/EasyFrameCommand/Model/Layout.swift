//
//  Layout.swift
//  easy-frame
//
//  Created by Alexander Schmutz on 27.01.25.
//

import SwiftUI

struct Layout {
    let deviceImageName: String
    let deviceScreenSize: CGSize
    var additionalScreenSizes: [CGSize] = []
    let devicePositioningOffset: CGSize
    let clipCornerRadius: CGFloat
    /// Overrides `clipCornerRadius` for the right corners (the iPhone Duo has small left and large right corners)
    var clipTrailingCornerRadius: CGFloat?
    
    /// Scales by the long side, so a landscape page keeps the text size of its portrait counterpart
    func relative(_ value: CGFloat) -> CGFloat {
        max(deviceScreenSize.width, deviceScreenSize.height) / 2796 * value
    }
    
    var allSupportedScreenSizes: [CGSize] {
        [deviceScreenSize] + additionalScreenSizes
    }
}
