//
//  ProfileView.swift
//  no_nico
//

import SwiftUI
import SwiftData

struct ProfileView: View {
    @Query private var habits: [Habit]
    @State private var vm = ProfileViewModel()

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    profileHeader
                    statsSection
                    achievementsSection
                }
                .padding()
            }
            .navigationTitle(L("Profile", "Профиль"))
            .onChange(of: habits) { _, newValue in
                vm.habits = newValue
            }
            .onAppear { vm.habits = habits }
        }
    }

    // MARK: - Header

    private var profileHeader: some View {
        GlassCard {
            VStack(spacing: 12) {
                Image(systemName: "person.crop.circle.fill")
                    .font(.system(size: 60))
                    .foregroundStyle(AppTheme.primaryGradient)

                if !UserSettings.shared.userName.isEmpty {
                    Text(UserSettings.shared.userName)
                        .font(.title2.bold())
                }

                HStack(spacing: 20) {
                    VStack {
                        Text("\(vm.habits.filter(\.isActive).count)")
                            .font(.title3.bold())
                        Text(L("Active", "Активных"))
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    Divider().frame(height: 30)
                    VStack {
                        Text("Lv.\(vm.highestLevel)")
                            .font(.title3.bold())
                        Text(L("Highest", "Максимум"))
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    Divider().frame(height: 30)
                    VStack {
                        Text("\(vm.totalXP)")
                            .font(.title3.bold())
                        Text(L("Total XP", "Всего XP"))
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
            }
        }
    }

    // MARK: - Stats

    private var statsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(L("Statistics", "Статистика"))
                .font(.headline)

            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                statCard(icon: "flame.fill", value: "\(vm.totalDaysFree)", label: L("Total Days Free", "Всего дней свободы"), color: .orange)
                statCard(icon: "checkmark.circle.fill", value: "\(vm.totalCheckIns)", label: L("Total Check-ins", "Всего отметок"), color: .blue)
                statCard(icon: "trophy.fill", value: "\(vm.longestStreak)", label: L("Longest Streak", "Рекорд серии"), color: .yellow)

                if vm.totalMoneySaved > 0 && UserSettings.shared.showMoneySaved {
                    statCard(icon: "banknote.fill", value: "\(UserSettings.shared.currencySymbol)\(Int(vm.totalMoneySaved))", label: L("Money Saved", "Сэкономлено"), color: .green)
                }
            }
        }
    }

    private func statCard(icon: String, value: String, label: String, color: Color) -> some View {
        GlassCard {
            VStack(spacing: 8) {
                Image(systemName: icon)
                    .font(.title2)
                    .foregroundStyle(color)
                Text(value)
                    .font(.title2.bold())
                Text(label)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
        }
    }

    // MARK: - Achievements

    private var achievementsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(L("Achievements", "Достижения"))
                    .font(.headline)
                Spacer()
                Text("\(vm.allAchievements.count)/\(AchievementType.allCases.count)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 4), spacing: 12) {
                ForEach(AchievementType.allCases) { ach in
                    AchievementBadge(
                        achievement: ach,
                        isUnlocked: vm.allAchievements.contains(where: { $0.id == ach.id })
                    )
                }
            }
        }
    }
}
