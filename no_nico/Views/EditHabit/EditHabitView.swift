//
//  EditHabitView.swift
//  no_nico
//

import SwiftUI

struct EditHabitView: View {
    @Environment(\.dismiss) private var dismiss
    @Bindable var habit: Habit

    @State private var name: String
    @State private var motivation: String
    @State private var dailyCost: Double
    @State private var checkInIntervalHours: Int
    @State private var selectedCategory: HabitCategory

    init(habit: Habit) {
        self.habit = habit
        _name = State(initialValue: habit.name)
        _motivation = State(initialValue: habit.motivation)
        _dailyCost = State(initialValue: habit.dailyCost)
        _checkInIntervalHours = State(initialValue: habit.checkInIntervalHours)
        _selectedCategory = State(initialValue: habit.category)
    }

    var body: some View {
        NavigationStack {
            Form {
                Section(L("Name", "Название")) {
                    TextField(L("Habit name", "Название привычки"), text: $name)
                }

                Section(L("Category", "Категория")) {
                    Picker(L("Category", "Категория"), selection: $selectedCategory) {
                        ForEach(HabitCategory.allCases) { cat in
                            Text("\(cat.emoji) \(cat.displayName)").tag(cat)
                        }
                    }
                }

                Section(L("Motivation", "Мотивация")) {
                    TextField(L("Your motivation", "Твоя мотивация"), text: $motivation, axis: .vertical)
                        .lineLimit(3...6)
                }

                Section(L("Daily Cost", "Стоимость в день")) {
                    HStack {
                        Text(UserSettings.shared.currencySymbol)
                        TextField("0", value: $dailyCost, format: .number)
                            .keyboardType(.decimalPad)
                    }
                }

                Section(L("Check-in Interval", "Интервал отметок")) {
                    Picker(L("Interval", "Интервал"), selection: $checkInIntervalHours) {
                        Text(L("Every 8h", "Каждые 8ч")).tag(8)
                        Text(L("Every 12h", "Каждые 12ч")).tag(12)
                        Text(L("Every 24h", "Каждые 24ч")).tag(24)
                    }
                    .pickerStyle(.segmented)
                }
            }
            .navigationTitle(L("Edit Habit", "Редактировать"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(L("Cancel", "Отмена")) { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button(L("Save", "Сохранить")) {
                        habit.name = name.trimmingCharacters(in: .whitespaces)
                        habit.categoryRaw = selectedCategory.rawValue
                        habit.motivation = motivation
                        habit.dailyCost = dailyCost
                        habit.checkInIntervalHours = checkInIntervalHours
                        NotificationManager.cancelReminders(for: habit)
                        NotificationManager.scheduleCheckInReminder(for: habit)
                        HapticManager.notification(.success)
                        dismiss()
                    }
                    .disabled(name.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }
        }
    }
}
