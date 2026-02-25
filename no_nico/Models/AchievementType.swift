//
//  AchievementType.swift
//  no_nico
//

import SwiftUI

enum AchievementType: String, CaseIterable, Identifiable, Sendable {
    case firstStep      = "first_step"
    case oneDay         = "one_day"
    case threeDays      = "three_days"
    case oneWeek        = "one_week"
    case twoWeeks       = "two_weeks"
    case oneMonth       = "one_month"
    case threeMonths    = "three_months"
    case sixMonths      = "six_months"
    case oneYear        = "one_year"
    case streakMaster   = "streak_master"

    var id: String { rawValue }

    var title: String {
        switch self {
        case .firstStep:    L("First Step",      "Первый шаг")
        case .oneDay:       L("24 Hours",        "24 часа")
        case .threeDays:    L("3 Days Strong",   "3 дня силы")
        case .oneWeek:      L("One Week",        "Одна неделя")
        case .twoWeeks:     L("Two Weeks",       "Две недели")
        case .oneMonth:     L("One Month",       "Один месяц")
        case .threeMonths:  L("Quarter Year",    "Квартал")
        case .sixMonths:    L("Half Year",       "Полгода")
        case .oneYear:      L("One Year",        "Один год")
        case .streakMaster: L("Streak Master",   "Мастер серии")
        }
    }

    var subtitle: String {
        switch self {
        case .firstStep:    L("You started your journey!",           "Ты начал свой путь!")
        case .oneDay:       L("A full day free!",                    "Целый день свободы!")
        case .threeDays:    L("3 days — the hardest part is over!",  "3 дня — самое сложное позади!")
        case .oneWeek:      L("A whole week! You're unstoppable!",   "Целая неделя! Тебя не остановить!")
        case .twoWeeks:     L("2 weeks — a new habit is forming!",   "2 недели — новая привычка формируется!")
        case .oneMonth:     L("1 month — incredible willpower!",     "1 месяц — невероятная сила воли!")
        case .threeMonths:  L("3 months — you've truly changed!",    "3 месяца — ты реально изменился!")
        case .sixMonths:    L("6 months — this is your new life!",   "6 месяцев — это твоя новая жизнь!")
        case .oneYear:      L("1 year — you're a legend!",           "1 год — ты легенда!")
        case .streakMaster: L("10 check-ins in a row!",              "10 отметок подряд!")
        }
    }

    var icon: String {
        switch self {
        case .firstStep:    "figure.walk"
        case .oneDay:       "sunrise.fill"
        case .threeDays:    "flame.fill"
        case .oneWeek:      "star.fill"
        case .twoWeeks:     "star.circle.fill"
        case .oneMonth:     "crown.fill"
        case .threeMonths:  "trophy.fill"
        case .sixMonths:    "medal.fill"
        case .oneYear:      "sparkles"
        case .streakMaster: "bolt.fill"
        }
    }

    var requiredDays: Int {
        switch self {
        case .firstStep: 0; case .oneDay: 1; case .threeDays: 3
        case .oneWeek: 7; case .twoWeeks: 14; case .oneMonth: 30
        case .threeMonths: 90; case .sixMonths: 180; case .oneYear: 365
        case .streakMaster: -1
        }
    }

    var gradient: LinearGradient {
        switch self {
        case .firstStep:
            LinearGradient(colors: [Color(hex: 0x74B9FF), Color(hex: 0x0984E3)], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .oneDay:
            LinearGradient(colors: [Color(hex: 0xFDCB6E), Color(hex: 0xF39C12)], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .threeDays:
            LinearGradient(colors: [Color(hex: 0xE17055), Color(hex: 0xD63031)], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .oneWeek:
            LinearGradient(colors: [Color(hex: 0x55EFC4), Color(hex: 0x00B894)], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .twoWeeks:
            LinearGradient(colors: [Color(hex: 0xA29BFE), Color(hex: 0x6C5CE7)], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .oneMonth:
            LinearGradient(colors: [Color(hex: 0xFD79A8), Color(hex: 0xE84393)], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .threeMonths:
            LinearGradient(colors: [Color(hex: 0xF9CA24), Color(hex: 0xF0932B)], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .sixMonths:
            LinearGradient(colors: [Color(hex: 0x38EF7D), Color(hex: 0x11998E)], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .oneYear:
            LinearGradient(colors: [Color(hex: 0xF7971E), Color(hex: 0xFFD200)], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .streakMaster:
            LinearGradient(colors: [Color(hex: 0x667EEA), Color(hex: 0x764BA2)], startPoint: .topLeading, endPoint: .bottomTrailing)
        }
    }
}
