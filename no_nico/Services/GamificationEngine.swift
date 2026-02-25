//
//  GamificationEngine.swift
//  no_nico
//

import Foundation

enum GamificationEngine {
    // MARK: - XP Constants
    static let xpPerCheckIn = 25
    static let xpPerDay = 10
    static let xpStreakBonus = 5
    static let antiCheatCooldownSeconds: TimeInterval = 300

    // MARK: - Level Calculation
    nonisolated static func level(for xp: Int) -> Int {
        max(1, Int(sqrt(Double(xp) / 100)) + 1)
    }

    nonisolated static func xpForLevel(_ level: Int) -> Int {
        let l = max(0, level - 1)
        return l * l * 100
    }

    nonisolated static func levelProgress(for xp: Int) -> Double {
        let lvl = level(for: xp)
        let currentLevelXP = xpForLevel(lvl)
        let nextLevelXP = xpForLevel(lvl + 1)
        let range = nextLevelXP - currentLevelXP
        guard range > 0 else { return 0 }
        return Double(xp - currentLevelXP) / Double(range)
    }

    // MARK: - Check-In Result
    struct CheckInResult: Sendable {
        let xpGained: Int
        let newLevel: Int
        let previousLevel: Int
        let leveledUp: Bool
        let newAchievements: [AchievementType]
        let message: String
    }

    // MARK: - Perform Check-In
    static func performCheckIn(for habit: Habit) -> CheckInResult {
        let previousLevel = habit.level
        let _ = habit.totalXP

        // Anti-cheat
        if let last = habit.lastCheckInDate {
            let elapsed = Date.now.timeIntervalSince(last)
            if elapsed < antiCheatCooldownSeconds {
                return CheckInResult(
                    xpGained: 0, newLevel: previousLevel, previousLevel: previousLevel,
                    leveledUp: false, newAchievements: [],
                    message: antiCheatMessages.randomElement() ?? L("Too soon!", "Слишком рано!")
                )
            }
        }

        // Calculate XP
        var xp = xpPerCheckIn
        let streak = habit.checkInHistory.count
        if streak > 0 { xp += xpStreakBonus * min(streak, 10) }
        if habit.streakDays >= 7 { xp += 10 }
        if habit.streakDays >= 30 { xp += 20 }

        habit.totalXP += xp
        habit.lastCheckInDate = .now
        habit.checkInHistory.append(.now)

        let newLevel = habit.level
        let leveledUp = newLevel > previousLevel

        // Check achievements
        let newAchievements = checkAchievements(for: habit)

        let message = leveledUp
            ? L("🎉 Level Up! You're now level \(newLevel)!", "🎉 Новый уровень! Теперь ты уровень \(newLevel)!")
            : L("+\(xp) XP earned! Keep going!", "+\(xp) XP заработано! Продолжай!")

        return CheckInResult(
            xpGained: xp, newLevel: newLevel, previousLevel: previousLevel,
            leveledUp: leveledUp, newAchievements: newAchievements,
            message: message
        )
    }

    // MARK: - Check Achievements
    static func checkAchievements(for habit: Habit) -> [AchievementType] {
        var newAchievements: [AchievementType] = []
        for ach in AchievementType.allCases {
            guard !habit.unlockedAchievementIDs.contains(ach.rawValue) else { continue }
            var unlocked = false
            switch ach {
            case .firstStep:
                unlocked = true
            case .streakMaster:
                unlocked = habit.checkInHistory.count >= 10
            default:
                if ach.requiredDays >= 0 {
                    unlocked = habit.streakDays >= ach.requiredDays
                }
            }
            if unlocked {
                habit.unlockedAchievementIDs.append(ach.rawValue)
                newAchievements.append(ach)
            }
        }
        return newAchievements
    }

    // MARK: - Motivational Quotes

    static var motivationalQuotes: [String] {
        LA([
            "Every day without it makes you stronger.",
            "You don't need it. You never did.",
            "One day at a time. You've got this.",
            "Your future self will thank you.",
            "Progress, not perfection.",
            "The pain of discipline is nothing compared to the pain of regret.",
            "You're not giving something up — you're gaining freedom.",
            "Believe you can, and you're halfway there.",
            "Small daily choices lead to big changes.",
            "Fall seven times, stand up eight.",
            "You're stronger than any craving.",
            "Every moment of resistance builds character.",
            "Freedom is on the other side of this battle.",
            "Your willpower is a muscle — train it daily.",
            "Today's struggle is tomorrow's strength.",
            "Don't count the days — make the days count.",
            "You've already survived 100% of your hardest days.",
            "Champions are made when no one is watching.",
            "The best time to change was yesterday. The next best time is now.",
            "You're writing a new story. Keep going."
        ], [
            "Каждый день без этого делает тебя сильнее.",
            "Тебе это не нужно. Никогда не было нужно.",
            "Один день за раз. У тебя получится.",
            "Будущий ты скажет спасибо.",
            "Прогресс, а не совершенство.",
            "Боль дисциплины ничто по сравнению с болью сожаления.",
            "Ты не отказываешься — ты обретаешь свободу.",
            "Поверь что можешь, и ты уже на полпути.",
            "Маленькие ежедневные решения ведут к большим переменам.",
            "Упади семь раз — встань восемь.",
            "Ты сильнее любой тяги.",
            "Каждый момент сопротивления формирует характер.",
            "Свобода по ту сторону этой битвы.",
            "Сила воли — это мышца. Тренируй её каждый день.",
            "Сегодняшняя борьба — завтрашняя сила.",
            "Не считай дни — делай дни значимыми.",
            "Ты уже пережил 100% своих самых тяжёлых дней.",
            "Чемпионы рождаются, когда никто не смотрит.",
            "Лучшее время измениться было вчера. Следующее лучшее — сейчас.",
            "Ты пишешь новую историю. Продолжай."
        ])
    }

    // MARK: - Anti-Cheat Messages

    static var antiCheatMessages: [String] {
        LA([
            "Whoa, slow down! Check in again later.",
            "Too soon! Give yourself some time.",
            "Patience is part of the journey 🧘",
            "Come back in a few minutes!",
            "Easy there! Quality over quantity."
        ], [
            "Полегче! Отметься позже.",
            "Слишком рано! Дай себе время.",
            "Терпение — часть пути 🧘",
            "Вернись через несколько минут!",
            "Спокойно! Качество важнее количества."
        ])
    }

    // MARK: - Craving Relief Messages

    static var cravingReliefMessages: [String] {
        LA([
            "This craving is temporary. You are permanent.",
            "Breathe through it. You're in control.",
            "3 minutes. That's all you need to outlast this.",
            "Think about how proud you'll feel after.",
            "You've beaten this before. Do it again.",
            "Your brain is lying to you. Stay strong.",
            "Every craving you resist rewires your brain.",
            "Drink a glass of water right now.",
            "Go for a quick walk. Change the scenery.",
            "Call someone. You don't have to do this alone.",
            "Remember why you started this journey.",
            "This moment will pass. Your strength won't.",
            "You are choosing health over habit.",
            "Picture yourself free. That's where you're headed.",
            "One more victory over temptation. You've got this."
        ], [
            "Эта тяга временна. Ты — постоянен.",
            "Продыши это. Ты контролируешь ситуацию.",
            "3 минуты. Это всё что нужно чтобы пережить.",
            "Подумай как гордо будешь себя чувствовать после.",
            "Ты побеждал это раньше. Сделай снова.",
            "Мозг тебе врёт. Будь сильным.",
            "Каждая тяга которой ты сопротивляешься перестраивает мозг.",
            "Выпей стакан воды прямо сейчас.",
            "Пройдись. Смени обстановку.",
            "Позвони кому-нибудь. Ты не один в этом.",
            "Вспомни почему ты начал этот путь.",
            "Этот момент пройдёт. Твоя сила останется.",
            "Ты выбираешь здоровье вместо привычки.",
            "Представь себя свободным. Туда ты идёшь.",
            "Ещё одна победа над искушением. У тебя получится."
        ])
    }

    // MARK: - Breathing Steps

    static var breathingSteps: [String] {
        LA([
            "Breathe in slowly... 4 seconds",
            "Hold your breath... 4 seconds",
            "Exhale slowly... 6 seconds",
            "Relax and repeat..."
        ], [
            "Медленно вдохни... 4 секунды",
            "Задержи дыхание... 4 секунды",
            "Медленно выдохни... 6 секунд",
            "Расслабься и повтори..."
        ])
    }

    // MARK: - Milestones

    struct Milestone: Sendable {
        let days: Int
        let title: String
        let icon: String
    }

    static var milestones: [Milestone] {
        [
            Milestone(days: 1,   title: L("First Day!",      "Первый день!"),      icon: "sunrise.fill"),
            Milestone(days: 3,   title: L("3 Days Strong",   "3 дня силы"),        icon: "flame.fill"),
            Milestone(days: 7,   title: L("One Week!",       "Одна неделя!"),      icon: "star.fill"),
            Milestone(days: 14,  title: L("Two Weeks!",      "Две недели!"),       icon: "star.circle.fill"),
            Milestone(days: 30,  title: L("One Month!",      "Один месяц!"),       icon: "crown.fill"),
            Milestone(days: 60,  title: L("Two Months!",     "Два месяца!"),       icon: "medal.fill"),
            Milestone(days: 90,  title: L("Quarter Year!",   "Квартал!"),          icon: "trophy.fill"),
            Milestone(days: 180, title: L("Half Year!",      "Полгода!"),          icon: "hands.clap.fill"),
            Milestone(days: 365, title: L("ONE YEAR!",       "ОДИН ГОД!"),         icon: "sparkles"),
        ]
    }
}
