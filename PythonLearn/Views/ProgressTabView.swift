//
//  ProgressTabView.swift
//  Python Learn
//

import SwiftUI

struct ProgressTabView: View {
    @EnvironmentObject var progressStore: ProgressStore
    
    private let badges: [Badge] = [
        Badge(id: "first", name: "First lesson", systemImage: "star.fill", requirement: "Complete 1 lesson"),
        Badge(id: "five", name: "Getting started", systemImage: "flame.fill", requirement: "Complete 5 lessons"),
        Badge(id: "all", name: "Curriculum complete", systemImage: "graduationcap.fill", requirement: "Complete all 12 lessons"),
        Badge(id: "challenges", name: "Challenge solver", systemImage: "puzzlepiece.extension.fill", requirement: "Complete 5 challenges")
    ]
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: AppLayout.cardSpacing) {
                    overallProgressCard
                    statsCard
                    badgesCard
                    achievementsCard
                }
                .padding(AppLayout.padding)
            }
            .background(Color(UIColor.systemGroupedBackground))
            .navigationTitle("Progress")
            .navigationBarTitleDisplayMode(.large)
        }
    }
    
    private var overallProgressCard: some View {
        VStack(alignment: .leading, spacing: AppLayout.paddingSmall) {
            Text("Overall progress")
                .font(.headline)
                .foregroundColor(.primary)
            SwiftUI.ProgressView(value: progressStore.progressPercentage(totalLessons: LessonData.allLessons.count) / 100)
                .tint(Color(UIColor.systemBlue))
            Text("\(progressStore.lessonsCompletedCount) of \(LessonData.allLessons.count) lessons (\(Int(progressStore.progressPercentage(totalLessons: LessonData.allLessons.count)))%)")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding(AppLayout.padding)
        .background(Color(UIColor.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: AppLayout.cornerRadius))
    }
    
    private var statsCard: some View {
        HStack(spacing: 0) {
            progressStat(value: "\(progressStore.lessonsCompletedCount)", label: "Lessons")
            Divider().frame(height: 40)
            progressStat(value: "\(progressStore.challengesCompletedCount)", label: "Challenges")
            Divider().frame(height: 40)
            progressStat(value: "\(progressStore.currentStreak)", label: "Day streak")
            Divider().frame(height: 40)
            progressStat(value: "\(progressStore.totalPoints)", label: "Points")
        }
        .padding(AppLayout.padding)
        .background(Color(UIColor.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: AppLayout.cornerRadius))
    }
    
    private func progressStat(value: String, label: String) -> some View {
        VStack(spacing: 4) {
            Text(value)
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(.primary)
            Text(label)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
    }
    
    private var badgesCard: some View {
        VStack(alignment: .leading, spacing: AppLayout.paddingSmall) {
            Text("Badges")
                .font(.headline)
                .foregroundColor(.primary)
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 100))], spacing: AppLayout.padding) {
                ForEach(badges) { badge in
                    VStack(spacing: 6) {
                        Image(systemName: badge.systemImage)
                            .font(.title)
                            .foregroundColor(progressStore.earnedBadgeIds.contains(badge.id) ? Color(UIColor.systemYellow) : Color(UIColor.tertiaryLabel))
                        Text(badge.name)
                            .font(.caption2)
                            .foregroundColor(.primary)
                            .multilineTextAlignment(.center)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(8)
                    .background(Color(UIColor.tertiarySystemGroupedBackground))
                    .clipShape(RoundedRectangle(cornerRadius: AppLayout.cornerRadius))
                }
            }
        }
        .padding(AppLayout.padding)
        .background(Color(UIColor.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: AppLayout.cornerRadius))
    }
    
    private var achievementsCard: some View {
        VStack(alignment: .leading, spacing: AppLayout.paddingSmall) {
            Text("Achievements")
                .font(.headline)
                .foregroundColor(.primary)
            Text("Complete lessons and challenges to earn badges and points.")
                .font(.body)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(AppLayout.padding)
        .background(Color(UIColor.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: AppLayout.cornerRadius))
    }
}
