//
//  HealthTimelineRow.swift
//  no_nico
//

import SwiftUI

struct HealthTimelineRow: View {
    let benefit: HealthBenefit
    let isUnlocked: Bool

    var body: some View {
        HStack(spacing: 12) {
            // Icon
            ZStack {
                Circle()
                    .fill(isUnlocked ? AppTheme.successGradient : LinearGradient(colors: [.gray.opacity(0.3)], startPoint: .top, endPoint: .bottom))
                    .frame(width: 40, height: 40)

                Image(systemName: benefit.icon)
                    .font(.body)
                    .foregroundStyle(isUnlocked ? .white : .white.opacity(0.4))
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(benefit.title)
                    .font(.subheadline.bold())
                    .foregroundStyle(isUnlocked ? .primary : .secondary)

                Text(benefit.description)
                    .font(.caption)
                    .foregroundStyle(isUnlocked ? .secondary : Color.secondary.opacity(0.5))
            }

            Spacer()

            if isUnlocked {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundStyle(.green)
            } else {
                Image(systemName: "lock.fill")
                    .foregroundStyle(.secondary.opacity(0.3))
            }
        }
        .padding(12)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 12))
        .opacity(isUnlocked ? 1 : 0.7)
    }
}
