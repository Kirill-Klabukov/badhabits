//
//  ProfileViewModel.swift
//  no_nico
//

import SwiftUI
import SwiftData

@Observable
class ProfileViewModel {
    var habits: [Habit] = []

    var totalDaysFree: Int {
        habits.filter(\.isActive).reduce(0) { $0 + $1.streakDays }
    }

    var totalMoneySaved: Double {
        habits.filter(\.isActive).reduce(0) { $0 + $1.moneySaved }
    }

    var totalXP: Int {
        habits.reduce(0) { $0 + $1.totalXP }
    }

    var highestLevel: Int {
        habits.map(\.level).max() ?? 1
    }

    var totalCheckIns: Int {
        habits.reduce(0) { $0 + $1.checkInHistory.count }
    }

    var allAchievements: [AchievementType] {
        let ids = Set(habits.flatMap(\.unlockedAchievementIDs))
        return AchievementType.allCases.filter { ids.contains($0.rawValue) }
    }

    var longestStreak: Int {
        habits.map(\.streakDays).max() ?? 0
    }
}
