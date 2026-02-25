//
//  SettingsView.swift
//  no_nico
//

import SwiftUI

struct SettingsView: View {
    @State private var settings = UserSettings.shared
    @State private var localization = LocalizationManager.shared
    @State private var showingResetAlert = false

    var body: some View {
        NavigationStack {
            Form {
                // MARK: - Language
                Section {
                    Picker(selection: $localization.appLanguage) {
                        ForEach(AppLanguage.allCases) { lang in
                            HStack {
                                Text(lang.flag)
                                Text(lang.displayName)
                            }
                            .tag(lang)
                        }
                    } label: {
                        Label(L("Language", "Язык"), systemImage: "globe")
                    }
                } header: {
                    Text(L("Language", "Язык"))
                } footer: {
                    Text(L("Choose app language or use system default", "Выберите язык приложения или системный по умолчанию"))
                }

                // MARK: - Profile
                Section(L("Profile", "Профиль")) {
                    HStack {
                        Label(L("Name", "Имя"), systemImage: "person.fill")
                        Spacer()
                        TextField(L("Your name", "Ваше имя"), text: $settings.userName)
                            .multilineTextAlignment(.trailing)
                            .onChange(of: settings.userName) { _, val in
                                UserSettings.shared.userName = val
                            }
                    }
                }

                // MARK: - Notifications
                Section(L("Notifications", "Уведомления")) {
                    Toggle(isOn: $settings.notificationsEnabled) {
                        Label(L("Reminders", "Напоминания"), systemImage: "bell.fill")
                    }
                    .onChange(of: settings.notificationsEnabled) { _, val in
                        UserSettings.shared.notificationsEnabled = val
                        if val { NotificationManager.requestPermission() }
                    }
                }

                // MARK: - Display
                Section(L("Display", "Отображение")) {
                    Toggle(isOn: $settings.showMoneySaved) {
                        Label(L("Show Money Saved", "Показывать экономию"), systemImage: "banknote.fill")
                    }
                    .onChange(of: settings.showMoneySaved) { _, val in
                        UserSettings.shared.showMoneySaved = val
                    }

                    HStack {
                        Label(L("Currency", "Валюта"), systemImage: "dollarsign.circle.fill")
                        Spacer()
                        TextField("$", text: $settings.currencySymbol)
                            .multilineTextAlignment(.trailing)
                            .frame(width: 50)
                            .onChange(of: settings.currencySymbol) { _, val in
                                UserSettings.shared.currencySymbol = val
                            }
                    }

                    Toggle(isOn: $settings.motivationalQuotesEnabled) {
                        Label(L("Motivational Quotes", "Мотивационные цитаты"), systemImage: "quote.bubble.fill")
                    }
                    .onChange(of: settings.motivationalQuotesEnabled) { _, val in
                        UserSettings.shared.motivationalQuotesEnabled = val
                    }

                    Toggle(isOn: $settings.hapticFeedbackEnabled) {
                        Label(L("Haptic Feedback", "Тактильная отдача"), systemImage: "hand.tap.fill")
                    }
                    .onChange(of: settings.hapticFeedbackEnabled) { _, val in
                        UserSettings.shared.hapticFeedbackEnabled = val
                    }
                }

                // MARK: - About
                Section(L("About", "О приложении")) {
                    HStack {
                        Label(L("Version", "Версия"), systemImage: "info.circle.fill")
                        Spacer()
                        Text("1.0.0")
                            .foregroundStyle(.secondary)
                    }

                    HStack {
                        Label(L("Made with", "Сделано с"), systemImage: "heart.fill")
                        Spacer()
                        Text("❤️ SwiftUI")
                            .foregroundStyle(.secondary)
                    }
                }

                // MARK: - Danger Zone
                Section {
                    Button(role: .destructive) {
                        showingResetAlert = true
                    } label: {
                        Label(L("Reset All Settings", "Сбросить настройки"), systemImage: "trash.fill")
                    }
                }
            }
            .navigationTitle(L("Settings", "Настройки"))
            .alert(L("Reset Settings", "Сброс настроек"), isPresented: $showingResetAlert) {
                Button(L("Cancel", "Отмена"), role: .cancel) {}
                Button(L("Reset", "Сбросить"), role: .destructive) {
                    resetSettings()
                }
            } message: {
                Text(L("This will reset all settings to defaults.", "Все настройки будут сброшены."))
            }
        }
    }

    private func resetSettings() {
        UserSettings.shared.notificationsEnabled = true
        UserSettings.shared.hapticFeedbackEnabled = true
        UserSettings.shared.showMoneySaved = true
        UserSettings.shared.currencySymbol = "$"
        UserSettings.shared.motivationalQuotesEnabled = true
        UserSettings.shared.userName = ""
        settings = UserSettings.shared
        localization.appLanguage = .system
    }
}
