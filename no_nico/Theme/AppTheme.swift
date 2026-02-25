//
//  AppTheme.swift
//  no_nico
//

import SwiftUI

enum AppTheme {
    // MARK: - Gradients
    static let primaryGradient = LinearGradient(
        colors: [Color(hex: 0x667EEA), Color(hex: 0x764BA2)],
        startPoint: .topLeading, endPoint: .bottomTrailing
    )
    static let successGradient = LinearGradient(
        colors: [Color(hex: 0x11998E), Color(hex: 0x38EF7D)],
        startPoint: .topLeading, endPoint: .bottomTrailing
    )
    static let warmGradient = LinearGradient(
        colors: [Color(hex: 0xF2994A), Color(hex: 0xF2C94C)],
        startPoint: .topLeading, endPoint: .bottomTrailing
    )
    static let dangerGradient = LinearGradient(
        colors: [Color(hex: 0xEB3349), Color(hex: 0xF45C43)],
        startPoint: .topLeading, endPoint: .bottomTrailing
    )
    static let calmGradient = LinearGradient(
        colors: [Color(hex: 0x89CFF0), Color(hex: 0x5B9BD5)],
        startPoint: .topLeading, endPoint: .bottomTrailing
    )

    // MARK: - Colors
    static let accentPrimary = Color(hex: 0x667EEA)
    static let accentSecondary = Color(hex: 0x764BA2)
    static let successColor = Color(hex: 0x38EF7D)
    static let warningColor = Color(hex: 0xF2994A)
    static let dangerColor = Color(hex: 0xEB3349)

    // MARK: - Layout
    static let cornerRadius: CGFloat = 20
    static let cardPadding: CGFloat = 16
    static let spacing: CGFloat = 12
}

// MARK: - Color Extension

extension Color {
    init(hex: UInt, alpha: Double = 1.0) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255,
            opacity: alpha
        )
    }
}
