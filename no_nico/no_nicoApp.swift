//
//  no_nicoApp.swift
//  no_nico
//

import SwiftUI
import SwiftData

@main
struct no_nicoApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: Habit.self)
    }
}
