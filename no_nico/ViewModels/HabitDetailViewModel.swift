//
//  HabitDetailViewModel.swift
//  no_nico
//

import SwiftUI

@Observable
class HabitDetailViewModel {
    var habit: Habit
    var showingEditSheet = false
    var showingDeleteAlert = false
    var showingCravingRelief = false
    var showingCheckInResult = false
    var showingLevelUp = false
    var checkInResult: GamificationEngine.CheckInResult?

    enum TimelineFilter: String, CaseIterable {
        case all, unlocked, locked

        var displayName: String {
            switch self {
            case .all:      L("All",      "Все")
            case .unlocked: L("Unlocked", "Открытые")
            case .locked:   L("Locked",   "Закрытые")
            }
        }
    }

    var timelineFilter: TimelineFilter = .all

    init(habit: Habit) {
        self.habit = habit
    }

    var allBenefits: [HealthBenefit] {
        HealthBenefit.timeline(for: habit.category)
    }

    var filteredBenefits: [HealthBenefit] {
        let elapsed = Date.now.timeIntervalSince(habit.startDate)
        switch timelineFilter {
        case .all:
            return allBenefits
        case .unlocked:
            return allBenefits.filter { elapsed >= $0.timeInterval }
        case .locked:
            return allBenefits.filter { elapsed < $0.timeInterval }
        }
    }

    func checkIn() {
        let result = GamificationEngine.performCheckIn(for: habit)
        checkInResult = result
        showingCheckInResult = true
        if result.leveledUp { showingLevelUp = true }
        HapticManager.notification(result.xpGained > 0 ? .success : .warning)
    }

    var unlockedAchievements: [AchievementType] {
        habit.unlockedAchievementIDs.compactMap { AchievementType(rawValue: $0) }
    }
}
