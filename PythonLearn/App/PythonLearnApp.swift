//
//  PythonLearnApp.swift
//  Python Learn
//  Teaches Python concepts with visual lessons and challenges (no code execution).
//

import SwiftUI

@main
struct PythonLearnApp: App {
    @StateObject private var progressStore = ProgressStore()
    @StateObject private var settingsStore = SettingsStore()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(progressStore)
                .environmentObject(settingsStore)
        }
    }
}
