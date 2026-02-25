//
//  Habit.swift
//  no_nico
//

import Foundation
import SwiftData

@Model
final class Habit {
    var id: UUID
    var name: String
    var categoryRaw: String
    var startDate: Date
    var motivation: String
    var dailyCost: Double
    var isActive: Bool
    var totalXP: Int
    var unlockedAchievementIDs: [String]
    var lastCheckInDate: Date?
    var createdAt: Date
    var checkInIntervalHours: Int
    var checkInHistory: [Date]

    init(
        name: String,
        category: HabitCategory,
        startDate: Date = .now,
        motivation: String = "",
        dailyCost: Double = 0,
        checkInIntervalHours: Int = 24
    ) {
        self.id = UUID()
        self.name = name
        self.categoryRaw = category.rawValue
        self.startDate = startDate
        self.motivation = motivation
        self.dailyCost = dailyCost
        self.isActive = true
        self.totalXP = 0
        self.unlockedAchievementIDs = []
        self.lastCheckInDate = nil
        self.createdAt = .now
        self.checkInIntervalHours = checkInIntervalHours
        self.checkInHistory = []
    }

    var category: HabitCategory {
        HabitCategory(rawValue: categoryRaw) ?? .other
    }

    // MARK: - Computed

    var streakDays: Int {
        Calendar.current.dateComponents([.day], from: startDate, to: .now).day ?? 0
    }

    var streakHours: Int {
        Calendar.current.dateComponents([.hour], from: startDate, to: .now).hour ?? 0
    }

    var moneySaved: Double {
        Double(streakDays) * dailyCost
    }

    var level: Int {
        GamificationEngine.level(for: totalXP)
    }

    var levelProgress: Double {
        GamificationEngine.levelProgress(for: totalXP)
    }

    var needsCheckIn: Bool {
        guard let last = lastCheckInDate else { return true }
        let hours = Calendar.current.dateComponents([.hour], from: last, to: .now).hour ?? 0
        return hours >= checkInIntervalHours
    }

    var hasCheckedInThisPeriod: Bool {
        guard let last = lastCheckInDate else { return false }
        let hours = Calendar.current.dateComponents([.hour], from: last, to: .now).hour ?? 0
        return hours < checkInIntervalHours
    }

    var hoursUntilNextCheckIn: Int {
        guard let last = lastCheckInDate else { return 0 }
        let elapsed = Calendar.current.dateComponents([.hour], from: last, to: .now).hour ?? 0
        return max(0, checkInIntervalHours - elapsed)
    }

    var minutesUntilNextCheckIn: Int {
        guard let last = lastCheckInDate else { return 0 }
        let elapsed = Calendar.current.dateComponents([.minute], from: last, to: .now).minute ?? 0
        let totalMinutes = checkInIntervalHours * 60
        return max(0, totalMinutes - elapsed)
    }

    var isStreakAtRisk: Bool {
        guard let last = lastCheckInDate else { return streakDays > 0 }
        let hours = Calendar.current.dateComponents([.hour], from: last, to: .now).hour ?? 0
        return hours >= checkInIntervalHours && hours < checkInIntervalHours + 6
    }
}
