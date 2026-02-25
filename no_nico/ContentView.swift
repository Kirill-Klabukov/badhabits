//
//  ContentView.swift
//  no_nico
//

import SwiftUI

struct ContentView: View {
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            Tab(value: 0) {
                DashboardView()
            } label: {
                Label(L("Home", "Главная"), systemImage: "house.fill")
            }

            Tab(value: 1) {
                ProfileView()
            } label: {
                Label(L("Profile", "Профиль"), systemImage: "person.fill")
            }

            Tab(value: 2) {
                SettingsView()
            } label: {
                Label(L("Settings", "Настройки"), systemImage: "gearshape.fill")
            }
        }
    }
}
