//
//  HealthBenefit.swift
//  no_nico
//

import Foundation

struct HealthBenefit: Identifiable, Sendable {
    let id = UUID()
    let timeInterval: TimeInterval
    let title: String
    let description: String
    let icon: String

    var isUnlocked: Bool {
        false // computed externally
    }

    static func timeline(for category: HabitCategory) -> [HealthBenefit] {
        switch category {
        case .smoking:
            return smokingTimeline
        case .vaping:
            return vapingTimeline
        case .alcohol:
            return alcoholTimeline
        case .caffeine, .energyDrinks:
            return caffeineTimeline
        case .sugar, .junkFood, .overeating:
            return sugarTimeline
        case .socialMedia, .phone, .gaming:
            return digitalTimeline
        case .herb:
            return herbTimeline
        case .snus, .hookah:
            return tobaccoTimeline
        case .porn:
            return pornTimeline
        case .procrastination:
            return procrastinationTimeline
        case .gambling:
            return gamblingTimeline
        case .substances:
            return substancesTimeline
        case .nailBiting:
            return nailBitingTimeline
        case .shopping:
            return shoppingTimeline
        case .lateNights:
            return lateNightsTimeline
        case .swearing:
            return swearingTimeline
        case .other:
            return generalTimeline
        }
    }

    // MARK: - Timelines

    private static var smokingTimeline: [HealthBenefit] {
        [
            HealthBenefit(timeInterval: 1200, title: L("20 Minutes", "20 минут"),
                          description: L("Heart rate begins to normalize", "Пульс начинает нормализоваться"), icon: "heart.fill"),
            HealthBenefit(timeInterval: 28800, title: L("8 Hours", "8 часов"),
                          description: L("Carbon monoxide levels drop by half", "Уровень угарного газа снижается вдвое"), icon: "wind"),
            HealthBenefit(timeInterval: 86400, title: L("24 Hours", "24 часа"),
                          description: L("Lungs begin clearing mucus", "Лёгкие начинают очищаться от слизи"), icon: "lungs.fill"),
            HealthBenefit(timeInterval: 172800, title: L("48 Hours", "48 часов"),
                          description: L("Sense of taste and smell improve", "Вкус и обоняние улучшаются"), icon: "nose"),
            HealthBenefit(timeInterval: 259200, title: L("72 Hours", "72 часа"),
                          description: L("Bronchial tubes relax, breathing easier", "Бронхи расслабляются, дышать легче"), icon: "wind"),
            HealthBenefit(timeInterval: 1_209_600, title: L("2 Weeks", "2 недели"),
                          description: L("Circulation improves significantly", "Кровообращение значительно улучшается"), icon: "figure.walk"),
            HealthBenefit(timeInterval: 2_592_000, title: L("1 Month", "1 месяц"),
                          description: L("Lung function increases up to 30%", "Объём лёгких увеличивается до 30%"), icon: "lungs.fill"),
            HealthBenefit(timeInterval: 7_776_000, title: L("3 Months", "3 месяца"),
                          description: L("Cilia restore, fewer infections", "Реснички восстанавливаются, инфекций меньше"), icon: "shield.fill"),
            HealthBenefit(timeInterval: 31_536_000, title: L("1 Year", "1 год"),
                          description: L("Heart disease risk drops by 50%", "Риск болезней сердца снижается на 50%"), icon: "heart.circle.fill"),
        ]
    }

    private static var vapingTimeline: [HealthBenefit] {
        [
            HealthBenefit(timeInterval: 3600, title: L("1 Hour", "1 час"),
                          description: L("Heart rate begins to normalize", "Пульс начинает нормализоваться"), icon: "heart.fill"),
            HealthBenefit(timeInterval: 86400, title: L("24 Hours", "24 часа"),
                          description: L("Nicotine levels in blood drop", "Уровень никотина в крови падает"), icon: "drop.fill"),
            HealthBenefit(timeInterval: 259200, title: L("3 Days", "3 дня"),
                          description: L("Nicotine fully leaves the body", "Никотин полностью покидает организм"), icon: "checkmark.circle.fill"),
            HealthBenefit(timeInterval: 604800, title: L("1 Week", "1 неделя"),
                          description: L("Sense of taste and smell improve", "Вкус и обоняние улучшаются"), icon: "nose"),
            HealthBenefit(timeInterval: 2_592_000, title: L("1 Month", "1 месяц"),
                          description: L("Lung irritation decreases significantly", "Раздражение лёгких значительно уменьшается"), icon: "lungs.fill"),
            HealthBenefit(timeInterval: 7_776_000, title: L("3 Months", "3 месяца"),
                          description: L("Lung function improves, less coughing", "Функция лёгких улучшается, меньше кашля"), icon: "wind"),
        ]
    }

    private static var alcoholTimeline: [HealthBenefit] {
        [
            HealthBenefit(timeInterval: 86400, title: L("24 Hours", "24 часа"),
                          description: L("Blood sugar levels stabilize", "Уровень сахара в крови стабилизируется"), icon: "drop.fill"),
            HealthBenefit(timeInterval: 259200, title: L("3 Days", "3 дня"),
                          description: L("Body fully detoxified from alcohol", "Организм полностью очищается от алкоголя"), icon: "checkmark.circle.fill"),
            HealthBenefit(timeInterval: 604800, title: L("1 Week", "1 неделя"),
                          description: L("Sleep quality improves", "Качество сна улучшается"), icon: "moon.zzz.fill"),
            HealthBenefit(timeInterval: 1_209_600, title: L("2 Weeks", "2 недели"),
                          description: L("Stomach lining begins to heal", "Слизистая желудка начинает заживать"), icon: "staroflife.fill"),
            HealthBenefit(timeInterval: 2_592_000, title: L("1 Month", "1 месяц"),
                          description: L("Liver fat reduces by up to 15%", "Жир в печени уменьшается до 15%"), icon: "liver.fill"),
            HealthBenefit(timeInterval: 7_776_000, title: L("3 Months", "3 месяца"),
                          description: L("Blood pressure normalizes", "Артериальное давление нормализуется"), icon: "heart.fill"),
            HealthBenefit(timeInterval: 31_536_000, title: L("1 Year", "1 год"),
                          description: L("Liver function greatly improved", "Функция печени значительно улучшена"), icon: "liver.fill"),
        ]
    }

    private static var caffeineTimeline: [HealthBenefit] {
        [
            HealthBenefit(timeInterval: 43200, title: L("12 Hours", "12 часов"),
                          description: L("Caffeine leaves your system", "Кофеин выводится из организма"), icon: "cup.and.saucer.fill"),
            HealthBenefit(timeInterval: 86400, title: L("24 Hours", "24 часа"),
                          description: L("Withdrawal headaches may begin", "Могут начаться головные боли отмены"), icon: "brain.head.profile"),
            HealthBenefit(timeInterval: 259200, title: L("3 Days", "3 дня"),
                          description: L("Withdrawal symptoms peak and fade", "Симптомы отмены достигают пика и угасают"), icon: "chart.line.downtrend.xyaxis"),
            HealthBenefit(timeInterval: 604800, title: L("1 Week", "1 неделя"),
                          description: L("Natural energy levels return", "Естественная энергия возвращается"), icon: "bolt.fill"),
            HealthBenefit(timeInterval: 1_209_600, title: L("2 Weeks", "2 недели"),
                          description: L("Sleep quality greatly improves", "Качество сна значительно улучшается"), icon: "moon.zzz.fill"),
            HealthBenefit(timeInterval: 2_592_000, title: L("1 Month", "1 месяц"),
                          description: L("Mood stabilizes without caffeine", "Настроение стабилизируется без кофеина"), icon: "face.smiling.fill"),
        ]
    }

    private static var sugarTimeline: [HealthBenefit] {
        [
            HealthBenefit(timeInterval: 86400, title: L("24 Hours", "24 часа"),
                          description: L("Blood sugar begins to stabilize", "Сахар в крови начинает стабилизироваться"), icon: "drop.fill"),
            HealthBenefit(timeInterval: 259200, title: L("3 Days", "3 дня"),
                          description: L("Sugar cravings reduce significantly", "Тяга к сахару значительно снижается"), icon: "chart.line.downtrend.xyaxis"),
            HealthBenefit(timeInterval: 604800, title: L("1 Week", "1 неделя"),
                          description: L("Energy levels become more stable", "Уровень энергии становится стабильнее"), icon: "bolt.fill"),
            HealthBenefit(timeInterval: 1_209_600, title: L("2 Weeks", "2 недели"),
                          description: L("Skin begins to look clearer", "Кожа начинает выглядеть чище"), icon: "sparkles"),
            HealthBenefit(timeInterval: 2_592_000, title: L("1 Month", "1 месяц"),
                          description: L("Gut health improves, inflammation down", "Здоровье кишечника улучшается, воспаление уменьшается"), icon: "staroflife.fill"),
        ]
    }

    private static var digitalTimeline: [HealthBenefit] {
        [
            HealthBenefit(timeInterval: 3600, title: L("1 Hour", "1 час"),
                          description: L("Anxiety from FOMO begins to fade", "Тревога от пропущенного начинает уходить"), icon: "brain.head.profile"),
            HealthBenefit(timeInterval: 86400, title: L("24 Hours", "24 часа"),
                          description: L("You feel more present", "Ты чувствуешь себя присутствующим"), icon: "eye.fill"),
            HealthBenefit(timeInterval: 259200, title: L("3 Days", "3 дня"),
                          description: L("Sleep quality improves", "Качество сна улучшается"), icon: "moon.zzz.fill"),
            HealthBenefit(timeInterval: 604800, title: L("1 Week", "1 неделя"),
                          description: L("Focus and attention span increase", "Фокус и концентрация внимания растут"), icon: "brain"),
            HealthBenefit(timeInterval: 2_592_000, title: L("1 Month", "1 месяц"),
                          description: L("Real-world relationships strengthen", "Отношения в реальном мире укрепляются"), icon: "person.2.fill"),
        ]
    }

    private static var herbTimeline: [HealthBenefit] {
        [
            HealthBenefit(timeInterval: 86400, title: L("24 Hours", "24 часа"),
                          description: L("THC begins processing out of body", "ТГК начинает выводиться из организма"), icon: "leaf.fill"),
            HealthBenefit(timeInterval: 259200, title: L("3 Days", "3 дня"),
                          description: L("Short-term memory starts improving", "Кратковременная память начинает улучшаться"), icon: "brain.head.profile"),
            HealthBenefit(timeInterval: 604800, title: L("1 Week", "1 неделя"),
                          description: L("Appetite normalizes", "Аппетит нормализуется"), icon: "fork.knife"),
            HealthBenefit(timeInterval: 2_592_000, title: L("1 Month", "1 месяц"),
                          description: L("Lung function begins to improve", "Функция лёгких начинает улучшаться"), icon: "lungs.fill"),
            HealthBenefit(timeInterval: 7_776_000, title: L("3 Months", "3 месяца"),
                          description: L("Mental clarity fully restored", "Ясность ума полностью восстановлена"), icon: "sparkles"),
        ]
    }

    private static var tobaccoTimeline: [HealthBenefit] {
        [
            HealthBenefit(timeInterval: 3600, title: L("1 Hour", "1 час"),
                          description: L("Heart rate begins to normalize", "Пульс начинает нормализоваться"), icon: "heart.fill"),
            HealthBenefit(timeInterval: 86400, title: L("24 Hours", "24 часа"),
                          description: L("Nicotine levels start to drop", "Уровень никотина начинает падать"), icon: "drop.fill"),
            HealthBenefit(timeInterval: 259200, title: L("3 Days", "3 дня"),
                          description: L("Nicotine clears from your body", "Никотин покидает организм"), icon: "checkmark.circle.fill"),
            HealthBenefit(timeInterval: 604800, title: L("1 Week", "1 неделя"),
                          description: L("Gum tissue begins recovery (snus)", "Ткани дёсен начинают восстановление"), icon: "mouth.fill"),
            HealthBenefit(timeInterval: 2_592_000, title: L("1 Month", "1 месяц"),
                          description: L("Oral health significantly improves", "Здоровье полости рта значительно улучшается"), icon: "face.smiling.fill"),
        ]
    }

    private static var pornTimeline: [HealthBenefit] {
        [
            HealthBenefit(timeInterval: 86400, title: L("24 Hours", "24 часа"),
                          description: L("Dopamine receptors begin reset", "Дофаминовые рецепторы начинают перезагрузку"), icon: "brain.head.profile"),
            HealthBenefit(timeInterval: 604800, title: L("1 Week", "1 неделя"),
                          description: L("Mental clarity begins to improve", "Ясность ума начинает улучшаться"), icon: "brain"),
            HealthBenefit(timeInterval: 1_209_600, title: L("2 Weeks", "2 недели"),
                          description: L("Confidence and motivation increase", "Уверенность и мотивация растут"), icon: "figure.stand"),
            HealthBenefit(timeInterval: 2_592_000, title: L("1 Month", "1 месяц"),
                          description: L("Brain rewiring underway", "Идёт перестройка мозга"), icon: "sparkles"),
            HealthBenefit(timeInterval: 7_776_000, title: L("3 Months", "3 месяца"),
                          description: L("Full dopamine sensitivity restored", "Полная чувствительность к дофамину восстановлена"), icon: "star.fill"),
        ]
    }

    private static var procrastinationTimeline: [HealthBenefit] {
        [
            HealthBenefit(timeInterval: 86400, title: L("1 Day", "1 день"),
                          description: L("You completed a full productive day!", "Ты завершил полностью продуктивный день!"), icon: "checkmark.circle.fill"),
            HealthBenefit(timeInterval: 259200, title: L("3 Days", "3 дня"),
                          description: L("New productive habits are forming", "Формируются новые продуктивные привычки"), icon: "arrow.triangle.2.circlepath"),
            HealthBenefit(timeInterval: 604800, title: L("1 Week", "1 неделя"),
                          description: L("Sense of accomplishment growing", "Чувство достижения растёт"), icon: "star.fill"),
            HealthBenefit(timeInterval: 2_592_000, title: L("1 Month", "1 месяц"),
                          description: L("Procrastination no longer your default", "Прокрастинация больше не твоё по умолчанию"), icon: "trophy.fill"),
        ]
    }

    private static var gamblingTimeline: [HealthBenefit] {
        [
            HealthBenefit(timeInterval: 86400, title: L("24 Hours", "24 часа"),
                          description: L("Financial bleeding has stopped", "Финансовое кровотечение остановлено"), icon: "banknote.fill"),
            HealthBenefit(timeInterval: 604800, title: L("1 Week", "1 неделя"),
                          description: L("Urges become less frequent", "Позывы становятся реже"), icon: "chart.line.downtrend.xyaxis"),
            HealthBenefit(timeInterval: 2_592_000, title: L("1 Month", "1 месяц"),
                          description: L("Financial stability improving", "Финансовая стабильность улучшается"), icon: "chart.line.uptrend.xyaxis"),
            HealthBenefit(timeInterval: 7_776_000, title: L("3 Months", "3 месяца"),
                          description: L("Trust and relationships rebuilding", "Доверие и отношения восстанавливаются"), icon: "person.2.fill"),
        ]
    }

    private static var substancesTimeline: [HealthBenefit] {
        [
            HealthBenefit(timeInterval: 86400, title: L("24 Hours", "24 часа"),
                          description: L("Body starts recovery process", "Организм начинает процесс восстановления"), icon: "cross.circle.fill"),
            HealthBenefit(timeInterval: 259200, title: L("3 Days", "3 дня"),
                          description: L("Acute withdrawal phase reduces", "Фаза острой абстиненции уменьшается"), icon: "chart.line.downtrend.xyaxis"),
            HealthBenefit(timeInterval: 604800, title: L("1 Week", "1 неделя"),
                          description: L("Sleep begins to normalize", "Сон начинает нормализоваться"), icon: "moon.zzz.fill"),
            HealthBenefit(timeInterval: 2_592_000, title: L("1 Month", "1 месяц"),
                          description: L("Brain chemistry rebalancing", "Химия мозга перебалансируется"), icon: "brain"),
            HealthBenefit(timeInterval: 7_776_000, title: L("3 Months", "3 месяца"),
                          description: L("Physical health greatly improves", "Физическое здоровье значительно улучшается"), icon: "figure.walk"),
        ]
    }

    private static var nailBitingTimeline: [HealthBenefit] {
        [
            HealthBenefit(timeInterval: 259200, title: L("3 Days", "3 дня"),
                          description: L("Nails start to heal and grow", "Ногти начинают заживать и расти"), icon: "hand.raised.fill"),
            HealthBenefit(timeInterval: 604800, title: L("1 Week", "1 неделя"),
                          description: L("Cuticles recovering", "Кутикулы восстанавливаются"), icon: "bandage.fill"),
            HealthBenefit(timeInterval: 2_592_000, title: L("1 Month", "1 месяц"),
                          description: L("Nails look noticeably healthier", "Ногти выглядят заметно здоровее"), icon: "sparkles"),
            HealthBenefit(timeInterval: 7_776_000, title: L("3 Months", "3 месяца"),
                          description: L("Fully grown, healthy nails!", "Полностью отросшие, здоровые ногти!"), icon: "hand.thumbsup.fill"),
        ]
    }

    private static var shoppingTimeline: [HealthBenefit] {
        [
            HealthBenefit(timeInterval: 86400, title: L("1 Day", "1 день"),
                          description: L("No impulsive purchases today", "Сегодня без импульсивных покупок"), icon: "cart.badge.minus"),
            HealthBenefit(timeInterval: 604800, title: L("1 Week", "1 неделя"),
                          description: L("Spending awareness growing", "Осознанность трат растёт"), icon: "eye.fill"),
            HealthBenefit(timeInterval: 2_592_000, title: L("1 Month", "1 месяц"),
                          description: L("Savings accumulating!", "Сбережения накапливаются!"), icon: "banknote.fill"),
            HealthBenefit(timeInterval: 7_776_000, title: L("3 Months", "3 месяца"),
                          description: L("Financial habits transformed", "Финансовые привычки трансформированы"), icon: "chart.line.uptrend.xyaxis"),
        ]
    }

    private static var lateNightsTimeline: [HealthBenefit] {
        [
            HealthBenefit(timeInterval: 86400, title: L("1 Day", "1 день"),
                          description: L("First proper night's sleep!", "Первый правильный ночной сон!"), icon: "moon.zzz.fill"),
            HealthBenefit(timeInterval: 259200, title: L("3 Days", "3 дня"),
                          description: L("Energy levels begin rising", "Уровень энергии начинает расти"), icon: "bolt.fill"),
            HealthBenefit(timeInterval: 604800, title: L("1 Week", "1 неделя"),
                          description: L("Circadian rhythm stabilizing", "Циркадный ритм стабилизируется"), icon: "clock.fill"),
            HealthBenefit(timeInterval: 2_592_000, title: L("1 Month", "1 месяц"),
                          description: L("Fully optimized sleep schedule", "Полностью оптимизированный режим сна"), icon: "sparkles"),
        ]
    }

    private static var swearingTimeline: [HealthBenefit] {
        [
            HealthBenefit(timeInterval: 86400, title: L("1 Day", "1 день"),
                          description: L("First day of clean speech!", "Первый день чистой речи!"), icon: "text.bubble.fill"),
            HealthBenefit(timeInterval: 604800, title: L("1 Week", "1 неделя"),
                          description: L("New speech patterns forming", "Формируются новые речевые паттерны"), icon: "brain"),
            HealthBenefit(timeInterval: 2_592_000, title: L("1 Month", "1 месяц"),
                          description: L("Clean speech feels natural now", "Чистая речь теперь ощущается естественно"), icon: "star.fill"),
        ]
    }

    private static var generalTimeline: [HealthBenefit] {
        [
            HealthBenefit(timeInterval: 86400, title: L("1 Day", "1 день"),
                          description: L("First day completed!", "Первый день завершён!"), icon: "checkmark.circle.fill"),
            HealthBenefit(timeInterval: 259200, title: L("3 Days", "3 дня"),
                          description: L("Building momentum", "Набираешь обороты"), icon: "flame.fill"),
            HealthBenefit(timeInterval: 604800, title: L("1 Week", "1 неделя"),
                          description: L("New neural pathways forming", "Формируются новые нейронные пути"), icon: "brain"),
            HealthBenefit(timeInterval: 2_592_000, title: L("1 Month", "1 месяц"),
                          description: L("Habit change is real!", "Изменение привычки реально!"), icon: "trophy.fill"),
            HealthBenefit(timeInterval: 7_776_000, title: L("3 Months", "3 месяца"),
                          description: L("This is your new lifestyle", "Это твой новый образ жизни"), icon: "sparkles"),
        ]
    }
}
