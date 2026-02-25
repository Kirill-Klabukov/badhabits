//
//  AddHabitViewModel.swift
//  no_nico
//

import SwiftUI

struct HabitTemplate: Identifiable {
    let id = UUID()
    let name: String
    let category: HabitCategory
    let emoji: String
    let motivation: String
    let dailyCost: Double
}

@Observable
class AddHabitViewModel {
    enum Step: Int, CaseIterable {
        case chooseMethod
        case nameAndCategory
        case details
        case review
    }

    var currentStep: Step = .chooseMethod
    var habitName = ""
    var selectedCategory: HabitCategory = .smoking
    var motivation = ""
    var dailyCost: Double = 0
    var startDate = Date.now
    var checkInIntervalHours: Int = 24

    var detectedCategory: HabitCategory?

    func onNameChanged() {
        if let match = HabitCategory.smartMatch(for: habitName) {
            detectedCategory = match
            selectedCategory = match
            if motivation.isEmpty { motivation = match.suggestedMotivation }
            if dailyCost == 0 { dailyCost = match.suggestedDailyCost }
            if checkInIntervalHours == 24 { checkInIntervalHours = match.defaultCheckInIntervalHours }
        }
    }

    func selectTemplate(_ template: HabitTemplate) {
        habitName = template.name
        selectedCategory = template.category
        motivation = template.motivation
        dailyCost = template.dailyCost
        checkInIntervalHours = template.category.defaultCheckInIntervalHours
        detectedCategory = template.category
        currentStep = .details
    }

    func nextStep() {
        guard let next = Step(rawValue: currentStep.rawValue + 1) else { return }
        currentStep = next
    }

    func previousStep() {
        guard let prev = Step(rawValue: currentStep.rawValue - 1) else { return }
        currentStep = prev
    }

    var isValid: Bool {
        !habitName.trimmingCharacters(in: .whitespaces).isEmpty
    }

    var stepTitle: String {
        switch currentStep {
        case .chooseMethod:    L("Choose Method",        "Способ добавления")
        case .nameAndCategory: L("Name & Category",      "Имя и категория")
        case .details:         L("Details",              "Детали")
        case .review:          L("Review",               "Обзор")
        }
    }

    static var templates: [HabitTemplate] {
        [
            HabitTemplate(name: L("Quit Smoking",          "Бросить курить"),           category: .smoking,         emoji: "🚬", motivation: HabitCategory.smoking.suggestedMotivation,         dailyCost: 8),
            HabitTemplate(name: L("Quit Vaping",           "Бросить вейп"),             category: .vaping,          emoji: "💨", motivation: HabitCategory.vaping.suggestedMotivation,          dailyCost: 5),
            HabitTemplate(name: L("Quit Snus",             "Бросить снюс"),             category: .snus,            emoji: "🫦", motivation: HabitCategory.snus.suggestedMotivation,            dailyCost: 4),
            HabitTemplate(name: L("Quit Hookah",           "Бросить кальян"),           category: .hookah,          emoji: "🌬️", motivation: HabitCategory.hookah.suggestedMotivation,          dailyCost: 3),
            HabitTemplate(name: L("Quit Alcohol",          "Бросить алкоголь"),         category: .alcohol,         emoji: "🍷", motivation: HabitCategory.alcohol.suggestedMotivation,         dailyCost: 15),
            HabitTemplate(name: L("Quit W**d",             "Бросить траву"),            category: .herb,            emoji: "🌿", motivation: HabitCategory.herb.suggestedMotivation,            dailyCost: 10),
            HabitTemplate(name: L("Quit Substances",       "Бросить вещества"),         category: .substances,      emoji: "💊", motivation: HabitCategory.substances.suggestedMotivation,      dailyCost: 20),
            HabitTemplate(name: L("Quit Junk Food",        "Бросить фастфуд"),          category: .junkFood,        emoji: "🍔", motivation: HabitCategory.junkFood.suggestedMotivation,        dailyCost: 12),
            HabitTemplate(name: L("Quit Sugar",            "Бросить сахар"),            category: .sugar,           emoji: "🍬", motivation: HabitCategory.sugar.suggestedMotivation,           dailyCost: 5),
            HabitTemplate(name: L("Quit Caffeine",         "Бросить кофеин"),           category: .caffeine,        emoji: "☕", motivation: HabitCategory.caffeine.suggestedMotivation,        dailyCost: 6),
            HabitTemplate(name: L("Quit Energy Drinks",    "Бросить энергетики"),       category: .energyDrinks,    emoji: "⚡", motivation: HabitCategory.energyDrinks.suggestedMotivation,    dailyCost: 6),
            HabitTemplate(name: L("Stop Overeating",       "Перестать переедать"),       category: .overeating,      emoji: "🍽️", motivation: HabitCategory.overeating.suggestedMotivation,      dailyCost: 10),
            HabitTemplate(name: L("Quit Social Media",     "Бросить соцсети"),          category: .socialMedia,     emoji: "📱", motivation: HabitCategory.socialMedia.suggestedMotivation,     dailyCost: 0),
            HabitTemplate(name: L("Quit Gaming",           "Бросить видеоигры"),        category: .gaming,          emoji: "🎮", motivation: HabitCategory.gaming.suggestedMotivation,          dailyCost: 0),
            HabitTemplate(name: L("Reduce Phone Usage",    "Меньше использовать телефон"), category: .phone,        emoji: "📵", motivation: HabitCategory.phone.suggestedMotivation,           dailyCost: 0),
            HabitTemplate(name: L("Quit Adult Content",    "Бросить контент 18+"),      category: .porn,            emoji: "🔞", motivation: HabitCategory.porn.suggestedMotivation,            dailyCost: 0),
            HabitTemplate(name: L("Stop Procrastinating",  "Перестать прокрастинировать"), category: .procrastination, emoji: "⏰", motivation: HabitCategory.procrastination.suggestedMotivation, dailyCost: 0),
            HabitTemplate(name: L("Quit Gambling",         "Бросить азартные игры"),    category: .gambling,        emoji: "🎰", motivation: HabitCategory.gambling.suggestedMotivation,        dailyCost: 30),
            HabitTemplate(name: L("Stop Nail Biting",      "Перестать грызть ногти"),   category: .nailBiting,      emoji: "💅", motivation: HabitCategory.nailBiting.suggestedMotivation,      dailyCost: 0),
            HabitTemplate(name: L("Stop Impulse Shopping", "Перестать импульсивно покупать"), category: .shopping,   emoji: "🛍️", motivation: HabitCategory.shopping.suggestedMotivation,       dailyCost: 40),
            HabitTemplate(name: L("Fix Sleep Schedule",    "Наладить режим сна"),       category: .lateNights,      emoji: "🌙", motivation: HabitCategory.lateNights.suggestedMotivation,      dailyCost: 0),
            HabitTemplate(name: L("Stop Swearing",         "Перестать ругаться"),        category: .swearing,        emoji: "🤬", motivation: HabitCategory.swearing.suggestedMotivation,       dailyCost: 0),
        ]
    }
}
