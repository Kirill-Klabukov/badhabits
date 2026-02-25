//
//  XPProgressBar.swift
//  no_nico
//

import SwiftUI

struct XPProgressBar: View {
    let progress: Double
    let gradient: LinearGradient
    var height: CGFloat = 8

    var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .leading) {
                Capsule()
                    .fill(.white.opacity(0.1))

                Capsule()
                    .fill(gradient)
                    .frame(width: max(0, geo.size.width * min(1.0, progress)))
                    .animation(.spring(duration: 0.6), value: progress)
            }
        }
        .frame(height: height)
    }
}
