//
//  LocalizationManager.swift
//  no_nico
//
//  Manages app language selection and provides localized string resolution.
//

import SwiftUI

// MARK: - Supported Languages

enum AppLanguage: String, CaseIterable, Identifiable, Codable, Sendable {
    case system  = "system"
    case english = "en"
    case russian = "ru"

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .system:  "System"
        case .english: "English"
        case .russian: "Русский"
        }
    }

    var flag: String {
        switch self {
        case .system:  "🌐"
        case .english: "🇺🇸"
        case .russian: "🇷🇺"
        }
    }
}

// MARK: - Localization Manager

@Observable
final class LocalizationManager: @unchecked Sendable {
    static let shared = LocalizationManager()

    var appLanguage: AppLanguage {
        didSet {
            UserDefaults.standard.set(appLanguage.rawValue, forKey: "appLanguage")
            _resolveLanguage()
        }
    }

    /// The resolved language code: "en" or "ru"
    private(set) var resolvedCode: String = "en"

    /// Convenience: is the resolved language Russian?
    var isRussian: Bool { resolvedCode == "ru" }

    private init() {
        let saved = UserDefaults.standard.string(forKey: "appLanguage") ?? "system"
        self.appLanguage = AppLanguage(rawValue: saved) ?? .system
        _resolveLanguage()
    }

    private func _resolveLanguage() {
        switch appLanguage {
        case .system:
            let preferred = Locale.preferredLanguages.first ?? "en"
            resolvedCode = preferred.hasPrefix("ru") ? "ru" : "en"
        case .english:
            resolvedCode = "en"
        case .russian:
            resolvedCode = "ru"
        }
    }
}

// MARK: - Global Localization Helper

/// Returns the localized string based on current app language.
/// Usage: `L("Hello", "Привет")`
func L(_ en: String, _ ru: String) -> String {
    LocalizationManager.shared.isRussian ? ru : en
}

/// Returns a localized array based on current app language.
func LA(_ en: [String], _ ru: [String]) -> [String] {
    LocalizationManager.shared.isRussian ? ru : en
}
