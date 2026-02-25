<p align="center">
  <img src="https://img.icons8.com/emoji/96/broken-chain-emoji.png" alt="Break Free Logo" width="96" />
</p>

<h1 align="center">BadHabits</h1>

<p align="center">
  <strong>Break free from bad habits. Track your progress. Level up your life.</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Platform-iOS_18+-blue?logo=apple" />
  <img src="https://img.shields.io/badge/Swift-6.0-orange?logo=swift" />
  <img src="https://img.shields.io/badge/SwiftUI-✓-purple" />
  <img src="https://img.shields.io/badge/SwiftData-✓-green" />
  <img src="https://img.shields.io/badge/License-MIT-lightgrey" />
</p>

---

## 🎯 About

**BadHabits** is a beautifully crafted iOS app that helps you quit bad habits through gamification, health timelines, and craving relief tools. Whether it's smoking, vaping, alcohol, social media, or any other habit — BadHabits turns your journey to a healthier life into an engaging game.

Built entirely with **SwiftUI** and **SwiftData**, the app runs natively on iOS 18+ with zero external dependencies.

---

## ✨ Features

### 🏠 Dashboard
- Track all your active habits at a glance
- See streak days, money saved, and XP progress
- Motivational quotes to keep you going
- Quick check-in buttons with anti-cheat protection

### 🎮 Gamification System
- **XP & Leveling** — earn experience points for every check-in
- **Streak Bonuses** — longer streaks = more XP per check-in
- **Achievements** — unlock badges from "First Step" to "One Year Legend"
- **Level-Up Animations** — celebrate your progress with style

### 🩺 Health Timelines
- Category-specific recovery milestones (20+ habit categories)
- Real-time progress tracking (e.g., *"After 24h your lungs begin clearing"*)
- Science-backed timelines for smoking, alcohol, caffeine, digital habits, and more

### 🧘 Craving Relief
- Guided **4-7-8 breathing exercises** with animated UI
- Context-aware tips tailored to your specific habit
- Motivational messages to push through tough moments

### 📊 Habit Categories (23+)
Smoking · Vaping · Snus · Hookah · Alcohol · Substances · Junk Food · Sugar · Caffeine · Energy Drinks · Overeating · Social Media · Gaming · Phone · Adult Content · Procrastination · Gambling · Nail Biting · Shopping · Late Nights · Swearing · and more

### 🌍 Localization
- Full **English** and **Russian** support
- System language auto-detection
- In-app language switcher

### 🎨 Design
- Glassmorphism UI with thin material backgrounds
- Beautiful gradient themes per achievement and category
- Haptic feedback throughout the experience
- Dark mode optimized

---

## 🏗️ Architecture

```
no_nico/
├── Models/           # SwiftData models & enums
│   ├── Habit.swift            # Core habit model with computed properties
│   ├── HabitCategory.swift    # 23+ habit categories with icons & tips
│   ├── AchievementType.swift  # Achievement badges & milestones
│   ├── HealthBenefit.swift    # Health recovery timelines
│   └── UserSettings.swift     # User preferences
├── ViewModels/       # MVVM view models
│   ├── DashboardViewModel.swift
│   ├── AddHabitViewModel.swift
│   ├── HabitDetailViewModel.swift
│   └── ProfileViewModel.swift
├── Views/            # SwiftUI views
│   ├── Dashboard/             # Main dashboard & habit cards
│   ├── HabitDetail/           # Detailed habit view & health timeline
│   ├── AddHabit/              # New habit creation flow
│   ├── EditHabit/             # Edit existing habits
│   ├── CravingRelief/         # Breathing exercises & tips
│   ├── Profile/               # User profile & achievements  
│   ├── Settings/              # App settings & language
│   └── Components/            # Reusable UI components
│       ├── GlassCard.swift
│       ├── AchievementBadge.swift
│       ├── AnimatedCounter.swift
│       ├── XPProgressBar.swift
│       ├── MilestoneCard.swift
│       └── LevelUpOverlay.swift
├── Services/         # Business logic
│   ├── GamificationEngine.swift    # XP, levels, achievements
│   ├── NotificationManager.swift   # Scheduled reminders
│   └── HapticManager.swift         # Haptic feedback
├── Theme/            # Design system
│   └── AppTheme.swift               # Colors, gradients, spacing
├── Localization/     # i18n support
│   └── LocalizationManager.swift
└── Extensions/       # Swift extensions
    └── Date+Extensions.swift
```

**Key Patterns:**
- **MVVM** architecture with `@Observable` view models
- **SwiftData** for persistence with `@Model` and `@Query`
- **Custom localization** via `L("English", "Русский")` helper function
- **Zero dependencies** — pure Apple frameworks only

---

## 🛠️ Requirements

| Requirement | Version |
|------------|---------|
| iOS | 18.0+ |
| Xcode | 16.0+ |
| Swift | 6.0+ |

---

## 🚀 Getting Started

1. **Clone the repository**
   ```bash
   git clone https://github.com/Kirill-Klabukov/badhabits.git
   ```

2. **Open in Xcode**
   ```bash
   cd badhabits/no_nico
   open no_nico.xcodeproj
   ```

3. **Build & Run**
   - Select your target device or simulator
   - Press `⌘R` to build and run

> No package dependencies to resolve — the project is ready to go!

---

## 📸 Screenshots

*Coming soon*

---

## 📄 License

This project is available under the **MIT License**. See the [LICENSE](LICENSE) file for details.

---

<p align="center">
  Made with ❤️ and SwiftUI
</p>
