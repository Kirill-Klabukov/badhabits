//
//  MilestoneCard.swift
//  no_nico
//

import SwiftUI

struct MilestoneCard: View {
    let milestone: GamificationEngine.Milestone
    let isUnlocked: Bool

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: milestone.icon)
                .font(.title2)
                .foregroundStyle(isUnlocked ? .yellow : .white.opacity(0.3))
                .frame(width: 40)

            VStack(alignment: .leading, spacing: 2) {
                Text(milestone.title)
                    .font(.subheadline.bold())
                    .foregroundStyle(isUnlocked ? .white : .white.opacity(0.4))

                Text(L("\(milestone.days) days", "\(milestone.days) дн."))
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.5))
            }

            Spacer()

            if isUnlocked {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundStyle(.green)
            } else {
                Image(systemName: "lock.fill")
                    .foregroundStyle(.white.opacity(0.2))
            }
        }
        .padding(12)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 12))
    }
}
