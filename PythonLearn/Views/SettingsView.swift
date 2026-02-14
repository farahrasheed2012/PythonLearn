//
//  SettingsView.swift
//  Python Learn
//

import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var settingsStore: SettingsStore
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Appearance")) {
                    Picker("Theme", selection: $settingsStore.themeMode) {
                        ForEach(SettingsStore.ThemeMode.allCases) { mode in
                            Text(mode.displayName).tag(mode)
                        }
                    }
                    .onChange(of: settingsStore.themeMode) { _ in settingsStore.save() }
                    HStack {
                        Text("Text size")
                        Slider(value: $settingsStore.textSizeScale, in: 0.8...1.4, step: 0.1)
                            .onChange(of: settingsStore.textSizeScale) { _ in settingsStore.save() }
                    }
                    Toggle("High contrast", isOn: $settingsStore.highContrastEnabled)
                        .onChange(of: settingsStore.highContrastEnabled) { _ in settingsStore.save() }
                }
                Section(header: Text("Feedback")) {
                    Toggle("Sound effects", isOn: $settingsStore.soundEnabled)
                        .onChange(of: settingsStore.soundEnabled) { _ in settingsStore.save() }
                    Toggle("Haptic feedback", isOn: $settingsStore.hapticEnabled)
                        .onChange(of: settingsStore.hapticEnabled) { _ in settingsStore.save() }
                }
                Section(header: Text("About")) {
                    HStack {
                        Text("Version")
                        Spacer()
                        Text("1.0")
                            .foregroundColor(.secondary)
                    }
                    Text("Python Learn teaches Python concepts with visual lessons and challenges. No code is executed—learn by reading, examples, and quizzes.")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}
