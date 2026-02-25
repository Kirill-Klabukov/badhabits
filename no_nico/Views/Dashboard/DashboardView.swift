//
//  DashboardView.swift
//  no_nico
//

import SwiftUI
import SwiftData

struct DashboardView: View {
    @Query(filter: #Predicate<Habit> { $0.isActive }, sort: \Habit.createdAt, order: .reverse)
    private var habits: [Habit]
    @State private var vm = DashboardViewModel()
    @Environment(\.modelContext) private var modelContext

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: AppTheme.spacing) {
                    // Quote
                    if UserSettings.shared.motivationalQuotesEnabled,
                       let quote = GamificationEngine.motivationalQuotes.randomElement() {
                        GlassCard {
                            HStack {
                                Image(systemName: "quote.opening")
                                    .foregroundStyle(AppTheme.accentPrimary)
                                Text(quote)
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                                    .italic()
                                Spacer()
                            }
                        }
                        .padding(.horizontal)
                    }

                    if habits.isEmpty {
                        emptyState
                    } else {
                        ForEach(habits) { habit in
                            NavigationLink(value: habit.id) {
                                HabitCardView(habit: habit, onCheckIn: {
                                    vm.checkIn(habit: habit)
                                }, onCraving: {
                                    vm.openCravingRelief(for: habit)
                                })
                            }
                            .buttonStyle(.plain)
                            .padding(.horizontal)
                        }
                    }
                }
                .padding(.vertical)
            }
            .navigationTitle(L("Dashboard", "Главная"))
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        vm.showingAddHabit = true
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                            .foregroundStyle(AppTheme.accentPrimary)
                    }
                }
            }
            .navigationDestination(for: UUID.self) { habitID in
                if let habit = habits.first(where: { $0.id == habitID }) {
                    HabitDetailView(habit: habit)
                }
            }
            .sheet(isPresented: $vm.showingAddHabit) {
                AddHabitView { habit in
                    modelContext.insert(habit)
                    NotificationManager.scheduleCheckInReminder(for: habit)
                }
            }
            .sheet(isPresented: $vm.showingCravingRelief) {
                if let habit = vm.cravingReliefHabit {
                    CravingReliefView(habit: habit)
                }
            }
            .overlay {
                if vm.showingLevelUp, let result = vm.checkInResult {
                    LevelUpOverlay(level: result.newLevel) {
                        vm.showingLevelUp = false
                    }
                }
            }
            .alert(L("Check-In", "Отметка"), isPresented: $vm.showingCheckInResult) {
                Button("OK") {}
            } message: {
                Text(vm.checkInResult?.message ?? "")
            }
        }
    }

    private var emptyState: some View {
        VStack(spacing: 20) {
            Spacer().frame(height: 60)
            Image(systemName: "leaf.fill")
                .font(.system(size: 60))
                .foregroundStyle(AppTheme.successGradient)

            Text(L("Start Your Journey", "Начни свой путь"))
                .font(.title2.bold())

            Text(L("Add your first habit to break free", "Добавь первую привычку чтобы освободиться"))
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)

            GlassButton(L("Add Habit", "Добавить привычку"), icon: "plus") {
                vm.showingAddHabit = true
            }
            .padding(.horizontal, 60)
        }
    }
}
