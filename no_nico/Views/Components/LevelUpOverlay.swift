//
//  LevelUpOverlay.swift
//  no_nico
//

import SwiftUI

struct LevelUpOverlay: View {
    let level: Int
    let onDismiss: () -> Void

    @State private var animateIn = false

    var body: some View {
        ZStack {
            Color.black.opacity(0.6)
                .ignoresSafeArea()
                .onTapGesture { onDismiss() }

            VStack(spacing: 24) {
                Image(systemName: "crown.fill")
                    .font(.system(size: 60))
                    .foregroundStyle(AppTheme.warmGradient)
                    .scaleEffect(animateIn ? 1 : 0.3)
                    .animation(.spring(response: 0.6, dampingFraction: 0.5), value: animateIn)

                Text(L("Level Up!", "Новый уровень!"))
                    .font(.largeTitle.bold())
                    .foregroundStyle(.white)

                Text(L("Level \(level)", "Уровень \(level)"))
                    .font(.title.bold())
                    .foregroundStyle(AppTheme.warmGradient)

                Text(L("Keep going, you're doing amazing!", "Продолжай, ты молодец!"))
                    .font(.body)
                    .foregroundStyle(.white.opacity(0.8))
                    .multilineTextAlignment(.center)

                GlassButton(L("Continue", "Продолжить"), icon: "arrow.right") {
                    onDismiss()
                }
                .padding(.horizontal, 40)
            }
            .padding(32)
            .offset(y: animateIn ? 0 : 50)
            .opacity(animateIn ? 1 : 0)
        }
        .onAppear {
            withAnimation(.easeOut(duration: 0.5)) { animateIn = true }
            HapticManager.notification(.success)
        }
    }
}
