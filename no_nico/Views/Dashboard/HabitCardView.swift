//
//  HabitCardView.swift
//  no_nico
//

import SwiftUI

struct HabitCardView: View {
    let habit: Habit
    let onCheckIn: () -> Void
    let onCraving: () -> Void

    var body: some View {
        GlassCard {
            VStack(alignment: .leading, spacing: 12) {
                // Header
                HStack {
                    Text(habit.category.emoji)
                        .font(.title)

                    VStack(alignment: .leading, spacing: 2) {
                        Text(habit.name)
                            .font(.headline)
                            .foregroundStyle(.primary)

                        Text(habit.category.displayName)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }

                    Spacer()

                    // Level badge
                    VStack(spacing: 2) {
                        Text("Lv.\(habit.level)")
                            .font(.caption.bold())
                            .foregroundStyle(.white)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(habit.category.gradient, in: Capsule())

                        XPProgressBar(progress: habit.levelProgress, gradient: habit.category.gradient, height: 4)
                            .frame(width: 50)
                    }
                }

                // Stats
                HStack(spacing: 16) {
                    statItem(
                        icon: "flame.fill",
                        value: "\(habit.streakDays)",
                        label: L("days", "дн."),
                        color: .orange
                    )

                    if habit.dailyCost > 0 && UserSettings.shared.showMoneySaved {
                        statItem(
                            icon: "banknote.fill",
                            value: "\(UserSettings.shared.currencySymbol)\(Int(habit.moneySaved))",
                            label: L("saved", "сэкон."),
                            color: .green
                        )
                    }

                    statItem(
                        icon: "checkmark.circle.fill",
                        value: "\(habit.checkInHistory.count)",
                        label: L("check-ins", "отметок"),
                        color: .blue
                    )

                    Spacer()
                }

                // Action buttons
                HStack(spacing: 10) {
                    if habit.needsCheckIn {
                        Button {
                            onCheckIn()
                        } label: {
                            HStack(spacing: 6) {
                                Image(systemName: "checkmark.circle.fill")
                                Text(L("Check In", "Отметиться"))
                                    .fontWeight(.semibold)
                            }
                            .font(.subheadline)
                            .foregroundStyle(.white)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                            .background(AppTheme.successGradient, in: Capsule())
                        }
                        .buttonStyle(.plain)
                    } else {
                        HStack(spacing: 6) {
                            Image(systemName: "checkmark.seal.fill")
                                .foregroundStyle(.green)
                            Text(L("Checked ✓", "Отмечено ✓"))
                                .font(.subheadline)
                                .foregroundStyle(.green)
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(.green.opacity(0.1), in: Capsule())

                        Text(L("Next in \(habit.hoursUntilNextCheckIn)h", "Через \(habit.hoursUntilNextCheckIn)ч"))
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }

                    Spacer()

                    Button {
                        onCraving()
                    } label: {
                        HStack(spacing: 4) {
                            Image(systemName: "hand.raised.fill")
                            Text(L("Struggling", "Тяжело"))
                        }
                        .font(.caption)
                        .foregroundStyle(.orange)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(.orange.opacity(0.1), in: Capsule())
                    }
                    .buttonStyle(.plain)
                }

                // Streak at risk
                if habit.isStreakAtRisk {
                    HStack(spacing: 6) {
                        Image(systemName: "exclamationmark.triangle.fill")
                        Text(L("Streak at risk! Check in now.", "Серия под угрозой! Отметься сейчас."))
                    }
                    .font(.caption.bold())
                    .foregroundStyle(.orange)
                    .padding(8)
                    .frame(maxWidth: .infinity)
                    .background(.orange.opacity(0.1), in: RoundedRectangle(cornerRadius: 8))
                }
            }
        }
    }

    private func statItem(icon: String, value: String, label: String, color: Color) -> some View {
        HStack(spacing: 4) {
            Image(systemName: icon)
                .foregroundStyle(color)
                .font(.caption)
            VStack(alignment: .leading, spacing: 0) {
                Text(value)
                    .font(.subheadline.bold())
                Text(label)
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }
        }
    }
}
