//
//  UserSettings.swift
//  no_nico
//

import SwiftUI

@Observable
final class UserSettings {
    static let shared = UserSettings()

    var notificationsEnabled: Bool {
        didSet { UserDefaults.standard.set(notificationsEnabled, forKey: "notificationsEnabled") }
    }
    var hapticFeedbackEnabled: Bool {
        didSet { UserDefaults.standard.set(hapticFeedbackEnabled, forKey: "hapticFeedbackEnabled") }
    }
    var showMoneySaved: Bool {
        didSet { UserDefaults.standard.set(showMoneySaved, forKey: "showMoneySaved") }
    }
    var currencySymbol: String {
        didSet { UserDefaults.standard.set(currencySymbol, forKey: "currencySymbol") }
    }
    var motivationalQuotesEnabled: Bool {
        didSet { UserDefaults.standard.set(motivationalQuotesEnabled, forKey: "motivationalQuotesEnabled") }
    }
    var userName: String {
        didSet { UserDefaults.standard.set(userName, forKey: "userName") }
    }

    private init() {
        let defaults = UserDefaults.standard
        self.notificationsEnabled = defaults.object(forKey: "notificationsEnabled") as? Bool ?? true
        self.hapticFeedbackEnabled = defaults.object(forKey: "hapticFeedbackEnabled") as? Bool ?? true
        self.showMoneySaved = defaults.object(forKey: "showMoneySaved") as? Bool ?? true
        self.currencySymbol = defaults.string(forKey: "currencySymbol") ?? "$"
        self.motivationalQuotesEnabled = defaults.object(forKey: "motivationalQuotesEnabled") as? Bool ?? true
        self.userName = defaults.string(forKey: "userName") ?? ""
    }
}
