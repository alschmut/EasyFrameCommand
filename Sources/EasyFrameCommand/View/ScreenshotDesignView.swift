//
//  ScreenshotDesignView.swift
//  easy-frame
//
//  Created by Alexander Schmutz on 27.01.25.
//

import SwiftUI

struct ScreenshotDesignView: View {
    let layout: Layout
    let locale: String
    let pageBackground: PageBackgroundConfig
    let title: String
    let framedScreenshotNSImage: NSImage

    var body: some View {
        ZStack {
            PageBackgroundView(pageBackground: pageBackground)

            VStack(spacing: 0) {
                let titleFontSize: CGFloat = 128
                Text(title)
                    .font(.system(size: layout.relative(titleFontSize)))
                    .lineSpacing(layout.relative(titleFontSize) / 7)
                    .fontWeight(.bold)
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                    .lineLimit(3)
                    .padding(.horizontal, layout.relative(20))
                    .frame(height: titleFrameHeight)

                Image(nsImage: framedScreenshotNSImage)
                    .resizable()
                    .scaledToFit()
                    .shadow(radius: layout.relative(20))
                    .padding(.bottom, layout.relative(50))
                    .frame(height: screenshotFrameHeight)
            }
        }
        .environment(\.locale, Locale(identifier: locale))
    }

    private var titleFrameHeight: CGFloat {
        layout.deviceScreenSize.height * 0.22
    }

    private var screenshotFrameHeight: CGFloat {
        layout.deviceScreenSize.height - titleFrameHeight
    }
}

#Preview {
    ScreenshotDesignView(
        layout: SupportedDevice.iPhone14ProMax.layout,
        locale: "en-GB",
        pageBackground: .defaultGradient,
        title: "My title",
        framedScreenshotNSImage: NSImage()
    )
}
