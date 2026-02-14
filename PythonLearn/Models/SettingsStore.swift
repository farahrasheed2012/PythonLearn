//
//  SettingsStore.swift
//  Python Learn
//

import Foundation
import SwiftUI

final class SettingsStore: ObservableObject {
    @Published var themeMode: ThemeMode = .auto
    @Published var textSizeScale: Double = 1.0
    @Published var soundEnabled: Bool = true
    @Published var hapticEnabled: Bool = true
    @Published var highContrastEnabled: Bool = false
    @Published var parentPIN: String?
    
    private let themeKey = "pythonlearn_theme"
    private let textScaleKey = "pythonlearn_text_scale"
    private let soundKey = "pythonlearn_sound"
    private let hapticKey = "pythonlearn_haptic"
    private let contrastKey = "pythonlearn_contrast"
    private let pinKey = "pythonlearn_pin"
    
    enum ThemeMode: String, CaseIterable, Identifiable {
        case light
        case dark
        case auto
        var id: String { rawValue }
        var displayName: String { rawValue.capitalized }
    }
    
    init() { load() }
    
    func save() {
        UserDefaults.standard.set(themeMode.rawValue, forKey: themeKey)
        UserDefaults.standard.set(textSizeScale, forKey: textScaleKey)
        UserDefaults.standard.set(soundEnabled, forKey: soundKey)
        UserDefaults.standard.set(hapticEnabled, forKey: hapticKey)
        UserDefaults.standard.set(highContrastEnabled, forKey: contrastKey)
        UserDefaults.standard.set(parentPIN, forKey: pinKey)
    }
    
    private func load() {
        if let raw = UserDefaults.standard.string(forKey: themeKey),
           let mode = ThemeMode(rawValue: raw) { themeMode = mode }
        textSizeScale = UserDefaults.standard.object(forKey: textScaleKey) as? Double ?? 1.0
        soundEnabled = UserDefaults.standard.object(forKey: soundKey) as? Bool ?? true
        hapticEnabled = UserDefaults.standard.object(forKey: hapticKey) as? Bool ?? true
        highContrastEnabled = UserDefaults.standard.bool(forKey: contrastKey)
        parentPIN = UserDefaults.standard.string(forKey: pinKey)
    }
}
