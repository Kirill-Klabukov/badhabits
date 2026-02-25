//
//  HabitCategory.swift
//  no_nico
//

import SwiftUI

enum HabitCategory: String, Codable, CaseIterable, Identifiable, Sendable {
    case smoking         = "smoking"
    case vaping          = "vaping"
    case snus            = "snus"
    case hookah          = "hookah"
    case alcohol         = "alcohol"
    case herb            = "herb"
    case substances      = "substances"
    case junkFood        = "junk_food"
    case sugar           = "sugar"
    case caffeine        = "caffeine"
    case energyDrinks    = "energy_drinks"
    case overeating      = "overeating"
    case socialMedia     = "social_media"
    case gaming          = "gaming"
    case phone           = "phone"
    case porn            = "porn"
    case procrastination = "procrastination"
    case gambling        = "gambling"
    case nailBiting      = "nail_biting"
    case shopping        = "shopping"
    case lateNights      = "late_nights"
    case swearing        = "swearing"
    case other           = "other"

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .smoking:         L("Smoking",         "Сигареты")
        case .vaping:          L("Vaping",          "Вейп")
        case .snus:            L("Snus",            "Снюс")
        case .hookah:          L("Hookah",          "Кальян")
        case .alcohol:         L("Alcohol",         "Алкоголь")
        case .herb:            L("W**d",            "Трава")
        case .substances:      L("Substances",      "Вещества")
        case .junkFood:        L("Junk Food",       "Фастфуд")
        case .sugar:           L("Sugar",           "Сахар")
        case .caffeine:        L("Caffeine",        "Кофеин")
        case .energyDrinks:    L("Energy Drinks",   "Энергетики")
        case .overeating:      L("Overeating",      "Переедание")
        case .socialMedia:     L("Social Media",    "Соцсети")
        case .gaming:          L("Gaming",          "Видеоигры")
        case .phone:           L("Phone",           "Телефон")
        case .porn:            L("Adult Content",   "Контент 18+")
        case .procrastination: L("Procrastination", "Прокрастинация")
        case .gambling:        L("Gambling",        "Азартные игры")
        case .nailBiting:      L("Nail Biting",     "Грызть ногти")
        case .shopping:        L("Shopping",        "Шопинг")
        case .lateNights:      L("Late Nights",     "Поздний сон")
        case .swearing:        L("Swearing",        "Мат")
        case .other:           L("Other",           "Другое")
        }
    }

    var icon: String {
        switch self {
        case .smoking:         "lungs.fill"
        case .vaping:          "cloud.fill"
        case .snus:            "mouth.fill"
        case .hookah:          "smoke.fill"
        case .alcohol:         "wineglass.fill"
        case .herb:            "leaf.fill"
        case .substances:      "pills.fill"
        case .junkFood:        "fork.knife"
        case .sugar:           "birthday.cake.fill"
        case .caffeine:        "cup.and.saucer.fill"
        case .energyDrinks:    "bolt.batteryblock.fill"
        case .overeating:      "takeoutbag.and.cup.and.straw.fill"
        case .socialMedia:     "bubble.left.and.bubble.right.fill"
        case .gaming:          "gamecontroller.fill"
        case .phone:           "iphone"
        case .porn:            "eye.slash.fill"
        case .procrastination: "clock.arrow.circlepath"
        case .gambling:        "dice.fill"
        case .nailBiting:      "hand.raised.fingers.spread.fill"
        case .shopping:        "cart.fill"
        case .lateNights:      "moon.zzz.fill"
        case .swearing:        "exclamationmark.bubble.fill"
        case .other:           "xmark.octagon.fill"
        }
    }

    var emoji: String {
        switch self {
        case .smoking: "🚬"; case .vaping: "💨"; case .snus: "🫦"; case .hookah: "🌬️"
        case .alcohol: "🍷"; case .herb: "🌿"; case .substances: "💊"
        case .junkFood: "🍔"; case .sugar: "🍬"; case .caffeine: "☕"
        case .energyDrinks: "⚡"; case .overeating: "🍽️"
        case .socialMedia: "📱"; case .gaming: "🎮"; case .phone: "📵"
        case .porn: "🔞"; case .procrastination: "⏰"; case .gambling: "🎰"
        case .nailBiting: "💅"; case .shopping: "🛍️"; case .lateNights: "🌙"
        case .swearing: "🤬"; case .other: "🚫"
        }
    }

    var gradient: LinearGradient {
        switch self {
        case .smoking:
            LinearGradient(colors: [Color(hex: 0xEB3349), Color(hex: 0xF45C43)], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .vaping:
            LinearGradient(colors: [Color(hex: 0x89CFF0), Color(hex: 0x5B9BD5)], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .snus:
            LinearGradient(colors: [Color(hex: 0x8B4513), Color(hex: 0xD2691E)], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .hookah:
            LinearGradient(colors: [Color(hex: 0x4A0E4E), Color(hex: 0x833471)], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .alcohol:
            LinearGradient(colors: [Color(hex: 0x764BA2), Color(hex: 0xA855F7)], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .herb:
            LinearGradient(colors: [Color(hex: 0x2D6A4F), Color(hex: 0x52B788)], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .substances:
            LinearGradient(colors: [Color(hex: 0x2C3E50), Color(hex: 0x4CA1AF)], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .junkFood:
            LinearGradient(colors: [Color(hex: 0xF2994A), Color(hex: 0xF2C94C)], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .sugar:
            LinearGradient(colors: [Color(hex: 0xEC4899), Color(hex: 0xF472B6)], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .caffeine:
            LinearGradient(colors: [Color(hex: 0x8B6914), Color(hex: 0xC49B3F)], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .energyDrinks:
            LinearGradient(colors: [Color(hex: 0x00B4D8), Color(hex: 0x90E0EF)], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .overeating:
            LinearGradient(colors: [Color(hex: 0xE76F51), Color(hex: 0xF4A261)], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .socialMedia:
            LinearGradient(colors: [Color(hex: 0x667EEA), Color(hex: 0x764BA2)], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .gaming:
            LinearGradient(colors: [Color(hex: 0x7B2FF7), Color(hex: 0xC084FC)], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .phone:
            LinearGradient(colors: [Color(hex: 0x3B82F6), Color(hex: 0x60A5FA)], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .porn:
            LinearGradient(colors: [Color(hex: 0x1E1E2E), Color(hex: 0x6C6C8A)], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .procrastination:
            LinearGradient(colors: [Color(hex: 0xF7971E), Color(hex: 0xFFD200)], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .gambling:
            LinearGradient(colors: [Color(hex: 0x11998E), Color(hex: 0x38EF7D)], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .nailBiting:
            LinearGradient(colors: [Color(hex: 0xF9A8D4), Color(hex: 0xFBCFE8)], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .shopping:
            LinearGradient(colors: [Color(hex: 0xFBBF24), Color(hex: 0xF59E0B)], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .lateNights:
            LinearGradient(colors: [Color(hex: 0x1E3A5F), Color(hex: 0x4C6EF5)], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .swearing:
            LinearGradient(colors: [Color(hex: 0xDC2626), Color(hex: 0xF87171)], startPoint: .topLeading, endPoint: .bottomTrailing)
        case .other:
            LinearGradient(colors: [Color(hex: 0x6B7280), Color(hex: 0x9CA3AF)], startPoint: .topLeading, endPoint: .bottomTrailing)
        }
    }

    var suggestedMotivation: String {
        switch self {
        case .smoking:         L("I want to breathe freely and protect my lungs",         "Хочу дышать свободно и защитить лёгкие")
        case .vaping:          L("I want to break free from nicotine addiction",           "Хочу избавиться от никотиновой зависимости")
        case .snus:            L("I want healthy gums and freedom from nicotine",          "Хочу здоровые дёсны и свободу от никотина")
        case .hookah:          L("I want clear lungs without smoke",                       "Хочу чистые лёгкие без дыма")
        case .alcohol:         L("I want a clear mind and a healthy liver",                "Хочу ясный ум и здоровую печень")
        case .herb:            L("I want mental clarity and a clean life",                 "Хочу ясность ума и чистую жизнь")
        case .substances:      L("I want to take back control of my life",                 "Хочу вернуть контроль над своей жизнью")
        case .junkFood:        L("I want a healthy body and real energy",                  "Хочу здоровое тело и настоящую энергию")
        case .sugar:           L("I want stable energy without sugar crashes",             "Хочу стабильную энергию без сахарных скачков")
        case .caffeine:        L("I want natural energy and better sleep",                 "Хочу естественную энергию и лучший сон")
        case .energyDrinks:    L("I want natural energy without chemicals",                "Хочу натуральную энергию без химии")
        case .overeating:      L("I want a mindful relationship with food",                "Хочу осознанное отношение к еде")
        case .socialMedia:     L("I want to live in reality, not in my feed",              "Хочу жить в реальности, а не в ленте")
        case .gaming:          L("I want to spend time on real achievements",              "Хочу тратить время на реальные достижения")
        case .phone:           L("I want to be present in the real world",                 "Хочу присутствовать в реальном мире")
        case .porn:            L("I want healthy relationships and mental clarity",         "Хочу здоровые отношения и ясный ум")
        case .procrastination: L("I want to take action now, not later",                   "Хочу действовать сейчас, а не потом")
        case .gambling:        L("I want control over my finances and emotions",           "Хочу контроль над финансами и эмоциями")
        case .nailBiting:      L("I want beautiful, healthy nails",                        "Хочу красивые, здоровые ногти")
        case .shopping:        L("I want mindful spending and financial freedom",           "Хочу осознанные траты и финансовую свободу")
        case .lateNights:      L("I want quality sleep and energized mornings",            "Хочу качественный сон и бодрые утра")
        case .swearing:        L("I want respectful speech and self-control",              "Хочу уважительную речь и самоконтроль")
        case .other:           L("I want to become the best version of myself",            "Хочу стать лучшей версией себя")
        }
    }

    var suggestedDailyCost: Double {
        switch self {
        case .smoking: 8; case .vaping: 5; case .snus: 4; case .hookah: 3
        case .alcohol: 15; case .herb: 10; case .substances: 20
        case .junkFood: 12; case .sugar: 5; case .caffeine: 6
        case .energyDrinks: 6; case .overeating: 10
        case .socialMedia: 0; case .gaming: 0; case .phone: 0; case .porn: 0
        case .procrastination: 0; case .gambling: 30; case .nailBiting: 0
        case .shopping: 40; case .lateNights: 0; case .swearing: 0; case .other: 0
        }
    }

    var cravingTips: [String] {
        switch self {
        case .smoking, .vaping, .snus, .hookah:
            LA(["Drink a full glass of cold water",
                "Take 10 slow, deep breaths",
                "Chew gum or have a hard candy",
                "Go for a quick 5-minute walk",
                "The craving will pass in 3-5 minutes — just wait it out"],
               ["Выпей полный стакан холодной воды",
                "Сделай 10 медленных глубоких вдохов",
                "Пожуй жвачку или съешь леденец",
                "Прогуляйся 5 минут",
                "Тяга пройдёт через 3-5 минут — просто подожди"])
        case .alcohol:
            LA(["Call a friend or someone you trust",
                "Drink sparkling water with lemon",
                "Write down what you're feeling right now",
                "Remember how you felt the morning after",
                "Do something with your hands — cook, draw, build"],
               ["Позвони другу или тому, кому доверяешь",
                "Выпей газировку с лимоном",
                "Запиши что ты сейчас чувствуешь",
                "Вспомни как тебе было утром после",
                "Займи руки — готовь, рисуй, мастери"])
        case .herb, .substances:
            LA(["Call someone you trust immediately",
                "Go for a run or a long walk outside",
                "Meditate for 5 minutes — focus on breathing",
                "Write down what you're feeling",
                "Remember why you decided to quit"],
               ["Немедленно позвони тому, кому доверяешь",
                "Выйди на пробежку или долгую прогулку",
                "Помедитируй 5 минут — сосредоточься на дыхании",
                "Запиши что ты чувствуешь",
                "Вспомни почему решил бросить"])
        case .junkFood, .sugar, .overeating:
            LA(["Drink a large glass of water first",
                "Eat a piece of fruit or some nuts",
                "Wait 15 minutes — the craving will fade",
                "Brush your teeth right now",
                "Go for a short walk to reset"],
               ["Сначала выпей большой стакан воды",
                "Съешь фрукт или орехи",
                "Подожди 15 минут — тяга пройдёт",
                "Почисти зубы прямо сейчас",
                "Пройдись чтобы перезагрузиться"])
        case .caffeine, .energyDrinks:
            LA(["Drink water with lemon",
                "Do a quick exercise for energy",
                "Get some fresh air outside",
                "Try herbal tea instead",
                "Make sure you're sleeping 7+ hours"],
               ["Выпей воду с лимоном",
                "Сделай быструю зарядку для энергии",
                "Выйди на свежий воздух",
                "Попробуй травяной чай",
                "Спи не менее 7 часов"])
        case .socialMedia, .phone, .gaming:
            LA(["Put your phone on airplane mode",
                "Go for a walk without any devices",
                "Pick up a physical book",
                "Call a friend for a real conversation",
                "Set a 30-minute offline timer"],
               ["Включи авиарежим на телефоне",
                "Прогуляйся без устройств",
                "Возьми бумажную книгу",
                "Позвони другу и поговори",
                "Поставь таймер на 30 минут оффлайн"])
        case .porn:
            LA(["Do physical exercise immediately",
                "Take a cold shower",
                "Call a friend",
                "Leave the house right now",
                "Meditate for 5 minutes"],
               ["Немедленно займись физическими упражнениями",
                "Прими холодный душ",
                "Позвони другу",
                "Выйди из дома прямо сейчас",
                "Помедитируй 5 минут"])
        case .procrastination:
            LA(["Just start for 2 minutes — that's all",
                "Break the task into tiny steps",
                "Remove all distractions first",
                "Set a 25-minute focus timer",
                "Reward yourself after you finish"],
               ["Просто начни на 2 минуты — это всё",
                "Разбей задачу на маленькие шаги",
                "Сначала убери все отвлечения",
                "Поставь таймер на 25 минут фокуса",
                "Награди себя после завершения"])
        case .gambling:
            LA(["Block all betting apps now",
                "Write down the amount you could have lost",
                "Call someone who cares about you",
                "Go exercise instead",
                "Remember your biggest loss"],
               ["Заблокируй все приложения для ставок",
                "Запиши сумму которую мог бы проиграть",
                "Позвони тому, кто заботится о тебе",
                "Иди тренироваться вместо этого",
                "Вспомни свой самый большой проигрыш"])
        case .nailBiting:
            LA(["Apply bitter nail polish",
                "Keep your hands busy with a stress ball",
                "Take a deep breath and notice the urge",
                "Keep your nails trimmed short",
                "Put on gloves as a reminder"],
               ["Нанеси горький лак для ногтей",
                "Займи руки антистресс-мячиком",
                "Глубоко вдохни и осознай позыв",
                "Держи ногти коротко подстриженными",
                "Надень перчатки как напоминание"])
        case .shopping:
            LA(["Wait 24 hours before any purchase",
                "Delete shopping apps from your phone",
                "Go for a walk instead of browsing",
                "Calculate your monthly savings",
                "Only buy from a pre-made list"],
               ["Подожди 24 часа перед покупкой",
                "Удали приложения магазинов с телефона",
                "Прогуляйся вместо просмотра товаров",
                "Посчитай свои месячные сбережения",
                "Покупай только по заранее составленному списку"])
        case .lateNights:
            LA(["Set a bedtime alarm",
                "Put your phone away 1 hour before bed",
                "Read a book in bed instead",
                "Take a warm shower before sleep",
                "Dim all lights 1 hour before bed"],
               ["Поставь будильник на время сна",
                "Убери телефон за час до сна",
                "Почитай книгу в кровати",
                "Прими тёплый душ перед сном",
                "Приглуши свет за час до сна"])
        case .swearing:
            LA(["Pause before you respond",
                "Replace the word with something neutral",
                "Take a deep breath first",
                "Think about how a child would hear you",
                "Start a swear jar challenge"],
               ["Сделай паузу перед ответом",
                "Замени слово на нейтральное",
                "Сначала глубоко вдохни",
                "Подумай как это услышит ребёнок",
                "Начни челлендж «банка за мат»"])
        case .other:
            LA(["Notice what triggers the urge",
                "Take 5 deep breaths",
                "Distract yourself for 5 minutes",
                "Write down your thoughts",
                "Remember your motivation"],
               ["Замечай что вызывает позыв",
                "Сделай 5 глубоких вдохов",
                "Отвлекись на 5 минут",
                "Запиши свои мысли",
                "Вспомни свою мотивацию"])
        }
    }

    var defaultCheckInIntervalHours: Int {
        switch self {
        case .smoking, .vaping, .snus, .hookah: 12
        case .alcohol, .herb, .substances: 24
        case .junkFood, .sugar, .overeating: 12
        case .caffeine, .energyDrinks: 24
        case .socialMedia, .phone, .gaming: 8
        case .porn: 24; case .procrastination: 8; case .gambling: 24
        case .nailBiting: 12; case .shopping: 24; case .lateNights: 24
        case .swearing: 12; case .other: 24
        }
    }

    // MARK: - Smart Matching

    var keywords: [String] {
        switch self {
        case .smoking:         ["smoke", "smoking", "cigarette", "cig", "tobacco", "nicotine", "marlboro", "сигарет", "курен", "курить", "табак", "никотин"]
        case .vaping:          ["vape", "vaping", "juul", "e-cig", "pod", "elf bar", "puff", "вейп", "айкос", "электрон"]
        case .snus:            ["snus", "nicotine pouch", "zyn", "dip", "chew", "snuff", "снюс", "жевательный табак"]
        case .hookah:          ["hookah", "shisha", "waterpipe", "кальян", "шиша"]
        case .alcohol:         ["alcohol", "drink", "drinking", "beer", "wine", "vodka", "whiskey", "bourbon", "cocktail", "booze", "liquor", "алкоголь", "пить", "пиво", "вино", "водка", "виски", "коктейль"]
        case .herb:            ["weed", "marijuana", "cannabis", "420", "joint", "blunt", "thc", "трава", "марихуана", "каннабис", "косяк"]
        case .substances:      ["drug", "substance", "pill", "mdma", "cocaine", "meth", "opioid", "наркотик", "вещество", "таблетк"]
        case .junkFood:        ["junk food", "fast food", "burger", "pizza", "fries", "takeout", "фастфуд", "бургер", "пицца", "картошка фри"]
        case .sugar:           ["sugar", "candy", "chocolate", "sweets", "dessert", "cookie", "cake", "ice cream", "сахар", "конфет", "шоколад", "сладости", "десерт", "мороженое"]
        case .caffeine:        ["caffeine", "coffee", "espresso", "latte", "americano", "кофе", "кофеин", "эспрессо", "латте"]
        case .energyDrinks:    ["energy drink", "red bull", "monster", "bang", "энергетик", "ред булл", "монстер"]
        case .overeating:      ["overeat", "binge", "emotional eating", "overeating", "переедан", "обжорств", "компульсивное"]
        case .socialMedia:     ["social media", "instagram", "tiktok", "twitter", "facebook", "reddit", "snapchat", "youtube", "scrolling", "соцсет", "инстаграм", "тикток"]
        case .gaming:          ["gaming", "video game", "fortnite", "league", "valorant", "игр", "видеоигр", "гейминг"]
        case .phone:           ["phone", "screen time", "screentime", "doom scroll", "телефон", "экран"]
        case .porn:            ["porn", "adult content", "nsfw", "onlyfans", "порно", "контент 18"]
        case .procrastination: ["procrastinat", "lazy", "putting off", "delaying", "прокрастинац", "лен", "откладыва"]
        case .gambling:        ["gambl", "bet", "betting", "casino", "slot", "poker", "lottery", "азарт", "ставк", "казино", "покер", "лотере"]
        case .nailBiting:      ["nail", "biting nails", "nail biting", "ногт", "грызть"]
        case .shopping:        ["shopping", "buying", "spending", "shopaholic", "шопинг", "покупк", "шопоголик"]
        case .lateNights:      ["late night", "staying up", "sleep late", "night owl", "поздн", "сон", "засыпа", "ночь"]
        case .swearing:        ["swear", "curse", "cursing", "profanity", "bad words", "мат", "ругат", "нецензурн"]
        case .other:           []
        }
    }

    static func smartMatch(for text: String) -> HabitCategory? {
        let lower = text.lowercased()
        guard lower.count >= 2 else { return nil }
        var bestMatch: HabitCategory?
        var bestScore = 0
        for cat in allCases where cat != .other {
            for keyword in cat.keywords {
                if lower.contains(keyword) || keyword.contains(lower) {
                    let score = min(lower.count, keyword.count)
                    if score > bestScore { bestScore = score; bestMatch = cat }
                }
            }
            if cat.displayName.lowercased().contains(lower) || lower.contains(cat.displayName.lowercased()) {
                let score = cat.displayName.count
                if score > bestScore { bestScore = score; bestMatch = cat }
            }
        }
        return bestMatch
    }
}
