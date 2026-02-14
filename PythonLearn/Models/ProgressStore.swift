//
//  ProgressStore.swift
//  Python Learn
//

import Foundation
import SwiftUI

final class ProgressStore: ObservableObject {
    @Published var completedLessonIds: Set<String> = []
    @Published var completedChallengeIds: Set<String> = []
    @Published var totalPoints: Int = 0
    @Published var currentStreak: Int = 0
    @Published var lastPracticeDate: Date?
    @Published var earnedBadgeIds: Set<String> = []
    
    private let completedLessonsKey = "pythonlearn_completed_lessons"
    private let completedChallengesKey = "pythonlearn_completed_challenges"
    private let totalPointsKey = "pythonlearn_total_points"
    private let streakKey = "pythonlearn_streak"
    private let lastDateKey = "pythonlearn_last_date"
    private let badgesKey = "pythonlearn_badges"
    
    init() { load() }
    
    var lessonsCompletedCount: Int { completedLessonIds.count }
    var challengesCompletedCount: Int { completedChallengeIds.count }
    
    func isLessonCompleted(_ id: String) -> Bool { completedLessonIds.contains(id) }
    func isChallengeCompleted(_ id: String) -> Bool { completedChallengeIds.contains(id) }
    
    func completeLesson(id: String) {
        completedLessonIds.insert(id)
        totalPoints += 10
        updateStreak()
        checkBadges()
        save()
    }
    
    func completeChallenge(id: String, points: Int) {
        completedChallengeIds.insert(id)
        totalPoints += points
        updateStreak()
        checkBadges()
        save()
    }
    
    private func checkBadges() {
        if lessonsCompletedCount >= 1 { earnedBadgeIds.insert("first") }
        if lessonsCompletedCount >= 5 { earnedBadgeIds.insert("five") }
        if lessonsCompletedCount >= 12 { earnedBadgeIds.insert("all") }
        if challengesCompletedCount >= 5 { earnedBadgeIds.insert("challenges") }
    }
    
    private func updateStreak() {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())
        guard let last = lastPracticeDate else {
            currentStreak = 1
            lastPracticeDate = Date()
            return
        }
        let lastDay = calendar.startOfDay(for: last)
        let days = calendar.dateComponents([.day], from: lastDay, to: today).day ?? 0
        if days == 0 { return }
        if days == 1 {
            currentStreak += 1
        } else {
            currentStreak = 1
        }
        lastPracticeDate = Date()
    }
    
    func progressPercentage( totalLessons: Int) -> Double {
        guard totalLessons > 0 else { return 0 }
        return Double(completedLessonIds.count) / Double(totalLessons) * 100
    }
    
    private func load() {
        if let arr = UserDefaults.standard.stringArray(forKey: completedLessonsKey) {
            completedLessonIds = Set(arr)
        }
        if let arr = UserDefaults.standard.stringArray(forKey: completedChallengesKey) {
            completedChallengeIds = Set(arr)
        }
        totalPoints = UserDefaults.standard.integer(forKey: totalPointsKey)
        currentStreak = UserDefaults.standard.integer(forKey: streakKey)
        lastPracticeDate = UserDefaults.standard.object(forKey: lastDateKey) as? Date
        if let arr = UserDefaults.standard.stringArray(forKey: badgesKey) {
            earnedBadgeIds = Set(arr)
        }
    }
    
    private func save() {
        UserDefaults.standard.set(Array(completedLessonIds), forKey: completedLessonsKey)
        UserDefaults.standard.set(Array(completedChallengeIds), forKey: completedChallengesKey)
        UserDefaults.standard.set(totalPoints, forKey: totalPointsKey)
        UserDefaults.standard.set(currentStreak, forKey: streakKey)
        UserDefaults.standard.set(lastPracticeDate, forKey: lastDateKey)
        UserDefaults.standard.set(Array(earnedBadgeIds), forKey: badgesKey)
    }
}

struct Badge: Identifiable {
    let id: String
    let name: String
    let systemImage: String
    let requirement: String
}
