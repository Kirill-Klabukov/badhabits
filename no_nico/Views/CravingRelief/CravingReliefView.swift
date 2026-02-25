//
//  CravingReliefView.swift
//  no_nico
//

import SwiftUI

struct CravingReliefView: View {
    let habit: Habit
    @Environment(\.dismiss) private var dismiss

    @State private var currentTipIndex = 0
    @State private var showBreathing = false
    @State private var breathingStep = 0
    @State private var breathingTimer: Timer?
    @State private var motivationMessage = ""

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    // Header
                    VStack(spacing: 8) {
                        Text(habit.category.emoji)
                            .font(.system(size: 50))
                        Text(L("Stay Strong", "Будь сильным"))
                            .font(.largeTitle.bold())
                        Text(L("This craving will pass.", "Эта тяга пройдёт."))
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    .padding(.top)

                    // Motivation message
                    if !motivationMessage.isEmpty {
                        GlassCard {
                            HStack {
                                Image(systemName: "heart.fill")
                                    .foregroundStyle(.pink)
                                Text(motivationMessage)
                                    .font(.subheadline)
                                    .italic()
                                Spacer()
                            }
                        }
                        .padding(.horizontal)
                    }

                    // Tips carousel
                    VStack(alignment: .leading, spacing: 12) {
                        Text(L("Tips for You", "Советы для тебя"))
                            .font(.headline)
                            .padding(.horizontal)

                        let tips = habit.category.cravingTips
                        if !tips.isEmpty {
                            TabView(selection: $currentTipIndex) {
                                ForEach(tips.indices, id: \.self) { i in
                                    GlassCard {
                                        HStack {
                                            Image(systemName: "lightbulb.fill")
                                                .foregroundStyle(.yellow)
                                                .font(.title3)
                                            Text(tips[i])
                                                .font(.body)
                                            Spacer()
                                        }
                                    }
                                    .padding(.horizontal)
                                    .tag(i)
                                }
                            }
                            .tabViewStyle(.page(indexDisplayMode: .always))
                            .frame(height: 120)
                        }
                    }

                    // Breathing exercise
                    VStack(spacing: 16) {
                        Text(L("Breathing Exercise", "Дыхательное упражнение"))
                            .font(.headline)

                        if showBreathing {
                            let steps = GamificationEngine.breathingSteps
                            VStack(spacing: 12) {
                                Circle()
                                    .fill(AppTheme.calmGradient)
                                    .frame(width: breathingStep % 2 == 0 ? 120 : 80)
                                    .animation(.easeInOut(duration: 4), value: breathingStep)

                                Text(steps[breathingStep % steps.count])
                                    .font(.title3.bold())
                                    .multilineTextAlignment(.center)
                                    .contentTransition(.numericText())
                                    .animation(.easeInOut, value: breathingStep)
                            }
                            .padding(.vertical)

                            Button {
                                stopBreathing()
                            } label: {
                                Text(L("Stop", "Стоп"))
                                    .foregroundStyle(.secondary)
                            }
                        } else {
                            GlassButton(L("Start Breathing", "Начать дыхание"), icon: "wind", gradient: AppTheme.calmGradient) {
                                startBreathing()
                            }
                            .padding(.horizontal, 40)
                        }
                    }

                    // Quick actions
                    VStack(spacing: 12) {
                        Text(L("Quick Actions", "Быстрые действия"))
                            .font(.headline)

                        GlassButton(L("I Resisted! 💪", "Я устоял! 💪"), icon: "hand.thumbsup.fill", gradient: AppTheme.successGradient) {
                            HapticManager.notification(.success)
                            dismiss()
                        }
                        .padding(.horizontal)

                        GlassButton(L("Get New Motivation", "Новая мотивация"), icon: "arrow.clockwise") {
                            withAnimation {
                                motivationMessage = GamificationEngine.cravingReliefMessages.randomElement() ?? ""
                            }
                        }
                        .padding(.horizontal)
                    }
                }
                .padding(.bottom, 30)
            }
            .navigationTitle(L("Craving Relief", "Помощь с тягой"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(L("Close", "Закрыть")) { dismiss() }
                }
            }
            .onAppear {
                motivationMessage = GamificationEngine.cravingReliefMessages.randomElement() ?? ""
            }
            .onDisappear {
                stopBreathing()
            }
        }
    }

    private func startBreathing() {
        showBreathing = true
        breathingStep = 0
        breathingTimer = Timer.scheduledTimer(withTimeInterval: 4, repeats: true) { [self] _ in
            Task { @MainActor in
                withAnimation { breathingStep += 1 }
            }
        }
    }

    private func stopBreathing() {
        showBreathing = false
        breathingTimer?.invalidate()
        breathingTimer = nil
    }
}
