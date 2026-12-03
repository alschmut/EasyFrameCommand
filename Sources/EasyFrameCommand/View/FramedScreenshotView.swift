//
//  FramedScreenshotView.swift
//  easy-frame
//
//  Created by Alexander Schmutz on 27.01.25.
//

import SwiftUI

struct FramedScreenshotView: View {
    let screenshotNSImage: NSImage
    let deviceNSImage: NSImage
    let deviceScreenSize: CGSize
    let clipCornerRadius: CGFloat
    let clipTrailingCornerRadius: CGFloat
    let devicePositioningOffset: CGSize

    var body: some View {
        ZStack {
            Image(nsImage: screenshotNSImage)
                .resizable()
                .frame(width: deviceScreenSize.width, height: deviceScreenSize.height)
                .clipShape(UnevenRoundedRectangle(
                    topLeadingRadius: clipCornerRadius,
                    bottomLeadingRadius: clipCornerRadius,
                    bottomTrailingRadius: clipTrailingCornerRadius,
                    topTrailingRadius: clipTrailingCornerRadius
                ))

            Image(nsImage: deviceNSImage)
                .resizable()
                .frame(width: deviceNSImage.pixelSize.width, height: deviceNSImage.pixelSize.height)
                .offset(devicePositioningOffset)
        }
    }
}
