//
//  NotificationManager.swift
//  no_nico
//

import UserNotifications

enum NotificationManager {
    static func requestPermission() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { _, _ in }
    }

    static func scheduleCheckInReminder(for habit: Habit) {
        let content = UNMutableNotificationContent()
        content.title = L("Time to check in!", "Время отметиться!")
        content.body = L("Stay strong with \(habit.name). You've got this! 💪", "Держись с «\(habit.name)». У тебя получится! 💪")
        content.sound = .default

        let trigger = UNTimeIntervalNotificationTrigger(
            timeInterval: Double(habit.checkInIntervalHours) * 3600,
            repeats: true
        )
        let request = UNNotificationRequest(
            identifier: "checkin_\(habit.id.uuidString)",
            content: content, trigger: trigger
        )
        UNUserNotificationCenter.current().add(request)
    }

    static func cancelReminders(for habit: Habit) {
        UNUserNotificationCenter.current().removePendingNotificationRequests(
            withIdentifiers: ["checkin_\(habit.id.uuidString)"]
        )
    }

    static func cancelAll() {
        UNUserNotificationCenter.current().removeAllPendingNotificationRequests()
    }
}
