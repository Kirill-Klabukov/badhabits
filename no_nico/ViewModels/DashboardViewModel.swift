//
//  DashboardViewModel.swift
//  no_nico
//

import SwiftUI

@Observable
class DashboardViewModel {
    var showingAddHabit = false
    var showingCravingRelief = false
    var cravingReliefHabit: Habit?
    var checkInResult: GamificationEngine.CheckInResult?
    var showingCheckInResult = false
    var showingLevelUp = false

    func checkIn(habit: Habit) {
        let result = GamificationEngine.performCheckIn(for: habit)
        checkInResult = result
        showingCheckInResult = true
        if result.leveledUp {
            showingLevelUp = true
        }
        HapticManager.notification(result.xpGained > 0 ? .success : .warning)
    }

    func openCravingRelief(for habit: Habit) {
        cravingReliefHabit = habit
        showingCravingRelief = true
    }
}
