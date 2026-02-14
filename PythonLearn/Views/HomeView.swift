//
//  HomeView.swift
//  Python Learn
//

import SwiftUI

struct HomeView: View {
    @EnvironmentObject var progressStore: ProgressStore
    @EnvironmentObject var settingsStore: SettingsStore
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    
    private var nextLesson: Lesson? {
        LessonData.allLessons.first { !progressStore.isLessonCompleted($0.id) }
    }
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: AppLayout.cardSpacing) {
                    welcomeCard
                    if let lesson = nextLesson {
                        dailyLessonCard(lesson)
                    }
                    statsCard
                    progressOverviewCard
                    recentAchievementCard
                }
                .padding(AppLayout.padding)
            }
            .background(Color(UIColor.systemGroupedBackground))
            .navigationTitle("Python Learn")
            .navigationBarTitleDisplayMode(.large)
        }
    }
    
    private var welcomeCard: some View {
        VStack(alignment: .leading, spacing: AppLayout.paddingSmall) {
            Text("Welcome back!")
                .font(.title2)
                .fontWeight(.semibold)
                .foregroundColor(.primary)
            Text("Ready to learn more Python?")
                .font(.body)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(AppLayout.padding)
        .background(Color(UIColor.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: AppLayout.cornerRadius))
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Welcome back. Ready to learn more Python?")
    }
    
    private func dailyLessonCard(_ lesson: Lesson) -> some View {
        VStack(alignment: .leading, spacing: AppLayout.cardSpacing) {
            Label("Daily lesson", systemImage: "book.fill")
                .font(.headline)
                .foregroundColor(.primary)
            Text(lesson.displayTitle)
                .font(.body)
                .foregroundColor(.secondary)
            NavigationLink(destination: LessonDetailView(lesson: lesson)) {
                HStack {
                    Text("Continue Learning")
                        .fontWeight(.semibold)
                    Image(systemName: "arrow.right")
                }
                .frame(maxWidth: .infinity)
                .frame(height: AppLayout.buttonHeight)
            }
            .buttonStyle(.borderedProminent)
        }
        .padding(AppLayout.padding)
        .background(Color(UIColor.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: AppLayout.cornerRadius))
    }
    
    private var statsCard: some View {
        HStack(spacing: 0) {
            statItem(value: "\(progressStore.lessonsCompletedCount)", label: "Lessons", icon: "checkmark.circle.fill", color: Color(UIColor.systemGreen))
            Divider().frame(height: 40)
            statItem(value: "\(progressStore.currentStreak)", label: "Day streak", icon: "flame.fill", color: Color(UIColor.systemOrange))
            Divider().frame(height: 40)
            statItem(value: "\(progressStore.totalPoints)", label: "Points", icon: "star.fill", color: Color(UIColor.systemYellow))
        }
        .padding(AppLayout.padding)
        .background(Color(UIColor.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: AppLayout.cornerRadius))
    }
    
    private func statItem(value: String, label: String, icon: String, color: Color) -> some View {
        VStack(spacing: 6) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(color)
            Text(value)
                .font(.headline)
                .foregroundColor(.primary)
            Text(label)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .accessibilityLabel("\(label): \(value)")
    }
    
    private var progressOverviewCard: some View {
        VStack(alignment: .leading, spacing: AppLayout.paddingSmall) {
            Text("Progress")
                .font(.headline)
                .foregroundColor(.primary)
            ProgressView(value: progressStore.progressPercentage(totalLessons: LessonData.allLessons.count) / 100)
                .tint(Color(UIColor.systemBlue))
            Text("\(Int(progressStore.progressPercentage(totalLessons: LessonData.allLessons.count)))% of curriculum")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding(AppLayout.padding)
        .background(Color(UIColor.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: AppLayout.cornerRadius))
    }
    
    private var recentAchievementCard: some View {
        VStack(alignment: .leading, spacing: AppLayout.paddingSmall) {
            Label("Recent", systemImage: "medal.fill")
                .font(.headline)
                .foregroundColor(.primary)
            if progressStore.lessonsCompletedCount > 0 {
                Text("You've completed \(progressStore.lessonsCompletedCount) lesson\(progressStore.lessonsCompletedCount == 1 ? "" : "s"). Keep it up!")
                    .font(.body)
                    .foregroundColor(.secondary)
            } else {
                Text("Complete your first lesson to earn an achievement!")
                    .font(.body)
                    .foregroundColor(.secondary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(AppLayout.padding)
        .background(Color(UIColor.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: AppLayout.cornerRadius))
    }
}
