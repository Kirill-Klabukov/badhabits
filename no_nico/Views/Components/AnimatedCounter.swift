//
//  AnimatedCounter.swift
//  no_nico
//

import SwiftUI

struct AnimatedCounter: View {
    let value: Int
    let font: Font
    let color: Color

    init(_ value: Int, font: Font = .title2.bold(), color: Color = .primary) {
        self.value = value
        self.font = font
        self.color = color
    }

    var body: some View {
        Text("\(value)")
            .font(font)
            .foregroundStyle(color)
            .contentTransition(.numericText())
            .animation(.spring(duration: 0.5), value: value)
    }
}
