//
//  AchievementBadge.swift
//  no_nico
//

import SwiftUI

struct AchievementBadge: View {
    let achievement: AchievementType
    let isUnlocked: Bool

    var body: some View {
        VStack(spacing: 8) {
            ZStack {
                Circle()
                    .fill(isUnlocked ? achievement.gradient : LinearGradient(colors: [.gray.opacity(0.3)], startPoint: .top, endPoint: .bottom))
                    .frame(width: 56, height: 56)

                Image(systemName: achievement.icon)
                    .font(.title3)
                    .foregroundStyle(isUnlocked ? .white : .white.opacity(0.3))
            }

            Text(achievement.title)
                .font(.caption2.bold())
                .foregroundStyle(isUnlocked ? .white : .white.opacity(0.4))
                .multilineTextAlignment(.center)
                .lineLimit(2)
        }
        .frame(width: 80)
    }
}
