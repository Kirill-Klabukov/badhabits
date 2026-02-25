//
//  HabitDetailView.swift
//  no_nico
//

import SwiftUI
import SwiftData

struct HabitDetailView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @State var vm: HabitDetailViewModel

    init(habit: Habit) {
        _vm = State(initialValue: HabitDetailViewModel(habit: habit))
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                headerCard
                statsGrid
                checkInSection
                timelineSection
                achievementsSection
                milestonesSection
                dangerZone
            }
            .padding()
        }
        .navigationTitle(vm.habit.name)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    vm.showingEditSheet = true
                } label: {
                    Image(systemName: "pencil.circle.fill")
                        .foregroundStyle(AppTheme.accentPrimary)
                }
            }
        }
        .sheet(isPresented: $vm.showingEditSheet) {
            EditHabitView(habit: vm.habit)
        }
        .sheet(isPresented: $vm.showingCravingRelief) {
            CravingReliefView(habit: vm.habit)
        }
        .overlay {
            if vm.showingLevelUp, let result = vm.checkInResult {
                LevelUpOverlay(level: result.newLevel) {
                    vm.showingLevelUp = false
                }
            }
        }
        .alert(L("Check-In", "Отметка"), isPresented: $vm.showingCheckInResult) {
            Button("OK") {}
        } message: {
            Text(vm.checkInResult?.message ?? "")
        }
        .alert(L("Delete Habit", "Удалить привычку"), isPresented: $vm.showingDeleteAlert) {
            Button(L("Cancel", "Отмена"), role: .cancel) {}
            Button(L("Delete", "Удалить"), role: .destructive) {
                NotificationManager.cancelReminders(for: vm.habit)
                modelContext.delete(vm.habit)
                dismiss()
            }
        } message: {
            Text(L("This action cannot be undone.", "Это действие нельзя отменить."))
        }
    }

    // MARK: - Header

    private var headerCard: some View {
        GlassCard {
            VStack(spacing: 12) {
                Text(vm.habit.category.emoji)
                    .font(.system(size: 50))

                Text(vm.habit.name)
                    .font(.title2.bold())

                if !vm.habit.motivation.isEmpty {
                    Text(vm.habit.motivation)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                }

                HStack(spacing: 4) {
                    Text(L("Level \(vm.habit.level)", "Уровень \(vm.habit.level)"))
                        .font(.subheadline.bold())
                    Text("•")
                        .foregroundStyle(.secondary)
                    Text("\(vm.habit.totalXP) XP")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                XPProgressBar(progress: vm.habit.levelProgress, gradient: vm.habit.category.gradient, height: 8)
            }
        }
    }

    // MARK: - Stats

    private var statsGrid: some View {
        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
            statCard(icon: "flame.fill", value: "\(vm.habit.streakDays)", label: L("Days Free", "Дней свободы"), color: .orange)
            statCard(icon: "clock.fill", value: "\(vm.habit.streakHours)", label: L("Hours", "Часов"), color: .blue)

            if vm.habit.dailyCost > 0 && UserSettings.shared.showMoneySaved {
                statCard(icon: "banknote.fill", value: "\(UserSettings.shared.currencySymbol)\(Int(vm.habit.moneySaved))", label: L("Saved", "Сэкономлено"), color: .green)
            }

            statCard(icon: "checkmark.circle.fill", value: "\(vm.habit.checkInHistory.count)", label: L("Check-ins", "Отметок"), color: .purple)
        }
    }

    private func statCard(icon: String, value: String, label: String, color: Color) -> some View {
        GlassCard {
            VStack(spacing: 8) {
                Image(systemName: icon)
                    .font(.title2)
                    .foregroundStyle(color)

                Text(value)
                    .font(.title.bold())

                Text(label)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity)
        }
    }

    // MARK: - Check-In

    private var checkInSection: some View {
        VStack(spacing: 12) {
            if vm.habit.needsCheckIn {
                GlassButton(L("Check In Now", "Отметиться сейчас"), icon: "checkmark.circle.fill", gradient: AppTheme.successGradient) {
                    vm.checkIn()
                }
            } else {
                GlassCard {
                    HStack {
                        Image(systemName: "checkmark.seal.fill")
                            .foregroundStyle(.green)
                        Text(L("Checked in! Next in \(vm.habit.hoursUntilNextCheckIn)h",
                                "Отмечено! Следующая через \(vm.habit.hoursUntilNextCheckIn)ч"))
                            .font(.subheadline)
                        Spacer()
                    }
                }
            }

            GlassButton(L("I'm Struggling", "Мне тяжело"), icon: "hand.raised.fill", gradient: AppTheme.warmGradient) {
                vm.showingCravingRelief = true
            }
        }
    }

    // MARK: - Timeline

    private var timelineSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(L("Health Timeline", "Шкала здоровья"))
                .font(.headline)

            Picker(L("Filter", "Фильтр"), selection: $vm.timelineFilter) {
                ForEach(HabitDetailViewModel.TimelineFilter.allCases, id: \.self) { filter in
                    Text(filter.displayName).tag(filter)
                }
            }
            .pickerStyle(.segmented)

            let elapsed = Date.now.timeIntervalSince(vm.habit.startDate)
            ForEach(vm.filteredBenefits) { benefit in
                HealthTimelineRow(benefit: benefit, isUnlocked: elapsed >= benefit.timeInterval)
            }
        }
    }

    // MARK: - Achievements

    private var achievementsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(L("Achievements", "Достижения"))
                .font(.headline)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(AchievementType.allCases) { ach in
                        AchievementBadge(
                            achievement: ach,
                            isUnlocked: vm.habit.unlockedAchievementIDs.contains(ach.rawValue)
                        )
                    }
                }
                .padding(.horizontal, 4)
            }
        }
    }

    // MARK: - Milestones

    private var milestonesSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(L("Milestones", "Вехи"))
                .font(.headline)

            ForEach(GamificationEngine.milestones, id: \.days) { milestone in
                MilestoneCard(
                    milestone: milestone,
                    isUnlocked: vm.habit.streakDays >= milestone.days
                )
            }
        }
    }

    // MARK: - Danger Zone

    private var dangerZone: some View {
        VStack(spacing: 12) {
            Divider()
            Text(L("Danger Zone", "Опасная зона"))
                .font(.caption)
                .foregroundStyle(.secondary)

            GlassButton(L("Delete Habit", "Удалить привычку"), icon: "trash.fill", gradient: AppTheme.dangerGradient) {
                vm.showingDeleteAlert = true
            }
        }
        .padding(.top)
    }
}
