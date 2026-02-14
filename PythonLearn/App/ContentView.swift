//
//  ContentView.swift
//  Python Learn
//  TabView: Home, Lessons, Challenges, Progress, Settings.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var progressStore: ProgressStore
    @EnvironmentObject var settingsStore: SettingsStore
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
                .tag(0)
            
            LessonsView()
                .tabItem {
                    Label("Lessons", systemImage: "book.fill")
                }
                .tag(1)
            
            ChallengesView()
                .tabItem {
                    Label("Challenges", systemImage: "puzzlepiece.extension.fill")
                }
                .tag(2)
            
            ProgressTabView()
                .tabItem {
                    Label("Progress", systemImage: "chart.bar.fill")
                }
                .tag(3)
            
            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gearshape.fill")
                }
                .tag(4)
        }
        .accessibilityLabel("Main tabs: Home, Lessons, Challenges, Progress, Settings")
    }
}
