//
//  AddHabitView.swift
//  no_nico
//

import SwiftUI

struct AddHabitView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var vm = AddHabitViewModel()
    let onSave: (Habit) -> Void

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Progress bar
                HStack(spacing: 4) {
                    ForEach(AddHabitViewModel.Step.allCases, id: \.rawValue) { step in
                        Capsule()
                            .fill(step.rawValue <= vm.currentStep.rawValue ? AppTheme.accentPrimary : Color.gray.opacity(0.3))
                            .frame(height: 4)
                    }
                }
                .padding(.horizontal)
                .padding(.top, 8)

                // Step content
                TabView(selection: $vm.currentStep) {
                    chooseMethodStep.tag(AddHabitViewModel.Step.chooseMethod)
                    nameAndCategoryStep.tag(AddHabitViewModel.Step.nameAndCategory)
                    detailsStep.tag(AddHabitViewModel.Step.details)
                    reviewStep.tag(AddHabitViewModel.Step.review)
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
                .animation(.easeInOut, value: vm.currentStep)
            }
            .navigationTitle(vm.stepTitle)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(L("Cancel", "Отмена")) { dismiss() }
                }
            }
        }
    }

    // MARK: - Step 1: Choose Method

    private var chooseMethodStep: some View {
        ScrollView {
            VStack(spacing: 20) {
                Text(L("How would you like to start?", "Как хочешь начать?"))
                    .font(.title2.bold())
                    .padding(.top)

                // Quick templates
                VStack(alignment: .leading, spacing: 10) {
                    Text(L("Quick Templates", "Быстрые шаблоны"))
                        .font(.headline)
                        .padding(.horizontal)

                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 10) {
                        ForEach(AddHabitViewModel.templates) { template in
                            Button {
                                vm.selectTemplate(template)
                            } label: {
                                VStack(spacing: 8) {
                                    Text(template.emoji)
                                        .font(.largeTitle)
                                    Text(template.name)
                                        .font(.caption.bold())
                                        .multilineTextAlignment(.center)
                                        .lineLimit(2)
                                }
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 12)
                                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 12))
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.horizontal)
                }

                // Custom
                GlassButton(L("Create Custom", "Создать свою"), icon: "pencil") {
                    vm.currentStep = .nameAndCategory
                }
                .padding(.horizontal)
            }
            .padding(.bottom, 20)
        }
    }

    // MARK: - Step 2: Name & Category

    private var nameAndCategoryStep: some View {
        ScrollView {
            VStack(spacing: 20) {
                VStack(alignment: .leading, spacing: 8) {
                    Text(L("What habit are you breaking?", "Какую привычку бросаешь?"))
                        .font(.headline)

                    TextField(L("e.g. Smoking, Social Media...", "напр. Курение, Соцсети..."), text: $vm.habitName)
                        .textFieldStyle(.roundedBorder)
                        .onChange(of: vm.habitName) { _, _ in vm.onNameChanged() }

                    if let detected = vm.detectedCategory {
                        HStack(spacing: 6) {
                            Text(detected.emoji)
                            Text(L("Detected: \(detected.displayName)", "Определено: \(detected.displayName)"))
                                .font(.caption)
                                .foregroundStyle(.green)
                        }
                        .transition(.opacity)
                    }
                }

                VStack(alignment: .leading, spacing: 8) {
                    Text(L("Category", "Категория"))
                        .font(.headline)

                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 90))], spacing: 8) {
                        ForEach(HabitCategory.allCases) { cat in
                            Button {
                                vm.selectedCategory = cat
                                if vm.dailyCost == 0 { vm.dailyCost = cat.suggestedDailyCost }
                                if vm.checkInIntervalHours == 24 { vm.checkInIntervalHours = cat.defaultCheckInIntervalHours }
                            } label: {
                                VStack(spacing: 4) {
                                    Text(cat.emoji)
                                        .font(.title3)
                                    Text(cat.displayName)
                                        .font(.caption2)
                                        .lineLimit(1)
                                }
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 8)
                                .background(
                                    vm.selectedCategory == cat ? cat.gradient : LinearGradient(colors: [.clear], startPoint: .top, endPoint: .bottom),
                                    in: RoundedRectangle(cornerRadius: 10)
                                )
                                .overlay(
                                    RoundedRectangle(cornerRadius: 10)
                                        .stroke(vm.selectedCategory == cat ? .clear : .gray.opacity(0.3), lineWidth: 1)
                                )
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }

                HStack {
                    Button {
                        vm.previousStep()
                    } label: {
                        Text(L("Back", "Назад"))
                    }
                    Spacer()
                    GlassButton(L("Next", "Далее"), icon: "arrow.right") {
                        vm.nextStep()
                    }
                    .frame(width: 150)
                    .disabled(!vm.isValid)
                    .opacity(vm.isValid ? 1 : 0.5)
                }
            }
            .padding()
        }
    }

    // MARK: - Step 3: Details

    private var detailsStep: some View {
        ScrollView {
            VStack(spacing: 20) {
                VStack(alignment: .leading, spacing: 8) {
                    Text(L("Your Motivation", "Твоя мотивация"))
                        .font(.headline)
                    TextField(L("Why are you quitting?", "Почему бросаешь?"), text: $vm.motivation, axis: .vertical)
                        .textFieldStyle(.roundedBorder)
                        .lineLimit(3...6)
                }

                VStack(alignment: .leading, spacing: 8) {
                    Text(L("Daily Cost", "Стоимость в день"))
                        .font(.headline)
                    HStack {
                        Text(UserSettings.shared.currencySymbol)
                        TextField("0", value: $vm.dailyCost, format: .number)
                            .textFieldStyle(.roundedBorder)
                            .keyboardType(.decimalPad)
                    }
                    Text(L("How much do you spend daily on this habit?", "Сколько тратишь в день на эту привычку?"))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                VStack(alignment: .leading, spacing: 8) {
                    Text(L("Check-in Interval", "Интервал отметок"))
                        .font(.headline)
                    Picker(L("Hours", "Часы"), selection: $vm.checkInIntervalHours) {
                        Text(L("Every 8h", "Каждые 8ч")).tag(8)
                        Text(L("Every 12h", "Каждые 12ч")).tag(12)
                        Text(L("Every 24h", "Каждые 24ч")).tag(24)
                    }
                    .pickerStyle(.segmented)
                }

                DatePicker(L("Start Date", "Дата начала"), selection: $vm.startDate, displayedComponents: .date)

                HStack {
                    Button {
                        vm.previousStep()
                    } label: {
                        Text(L("Back", "Назад"))
                    }
                    Spacer()
                    GlassButton(L("Next", "Далее"), icon: "arrow.right") {
                        vm.nextStep()
                    }
                    .frame(width: 150)
                }
            }
            .padding()
        }
    }

    // MARK: - Step 4: Review

    private var reviewStep: some View {
        ScrollView {
            VStack(spacing: 20) {
                Text(L("Review Your Habit", "Проверь привычку"))
                    .font(.title2.bold())

                GlassCard {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Text(vm.selectedCategory.emoji)
                                .font(.largeTitle)
                            VStack(alignment: .leading) {
                                Text(vm.habitName)
                                    .font(.headline)
                                Text(vm.selectedCategory.displayName)
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                        }

                        if !vm.motivation.isEmpty {
                            Label(vm.motivation, systemImage: "heart.fill")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }

                        if vm.dailyCost > 0 {
                            Label(L("\(UserSettings.shared.currencySymbol)\(String(format: "%.0f", vm.dailyCost))/day",
                                    "\(UserSettings.shared.currencySymbol)\(String(format: "%.0f", vm.dailyCost))/день"),
                                  systemImage: "banknote.fill")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }

                        Label(L("Check-in every \(vm.checkInIntervalHours)h", "Отметка каждые \(vm.checkInIntervalHours)ч"),
                              systemImage: "clock.fill")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }
                .padding(.horizontal)

                HStack {
                    Button {
                        vm.previousStep()
                    } label: {
                        Text(L("Back", "Назад"))
                    }
                    Spacer()
                    GlassButton(L("Start Journey", "Начать путь"), icon: "flag.fill", gradient: AppTheme.successGradient) {
                        let habit = Habit(
                            name: vm.habitName.trimmingCharacters(in: .whitespaces),
                            category: vm.selectedCategory,
                            startDate: vm.startDate,
                            motivation: vm.motivation,
                            dailyCost: vm.dailyCost,
                            checkInIntervalHours: vm.checkInIntervalHours
                        )
                        onSave(habit)
                        HapticManager.notification(.success)
                        dismiss()
                    }
                    .frame(width: 180)
                    .disabled(!vm.isValid)
                    .opacity(vm.isValid ? 1 : 0.5)
                }
                .padding(.horizontal)
            }
            .padding(.vertical)
        }
    }
}
