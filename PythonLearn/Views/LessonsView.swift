//
//  LessonsView.swift
//  Python Learn
//

import SwiftUI

struct LessonsView: View {
    @EnvironmentObject var progressStore: ProgressStore
    
    var body: some View {
        NavigationView {
            List {
                ForEach(LessonData.allLessons) { lesson in
                    NavigationLink(destination: LessonDetailView(lesson: lesson)) {
                        LessonRowView(lesson: lesson, isCompleted: progressStore.isLessonCompleted(lesson.id), isCurrent: isCurrentLesson(lesson))
                    }
                    .accessibilityLabel("\(lesson.displayTitle), \(progressStore.isLessonCompleted(lesson.id) ? "Completed" : "Not completed")")
                }
            }
            .listStyle(.insetGrouped)
            .background(Color(UIColor.systemGroupedBackground))
            .navigationTitle("Lessons")
            .navigationBarTitleDisplayMode(.large)
        }
    }
    
    private func isCurrentLesson(_ lesson: Lesson) -> Bool {
        guard let firstIncomplete = LessonData.allLessons.first(where: { !progressStore.isLessonCompleted($0.id) }) else { return false }
        return lesson.id == firstIncomplete.id
    }
}

struct LessonRowView: View {
    let lesson: Lesson
    let isCompleted: Bool
    let isCurrent: Bool
    
    var body: some View {
        HStack(spacing: AppLayout.padding) {
            ZStack {
                Circle()
                    .fill(isCompleted ? Color(UIColor.systemGreen).opacity(0.2) : (isCurrent ? Color(UIColor.systemBlue).opacity(0.2) : Color(UIColor.tertiarySystemFill)))
                    .frame(width: 44, height: 44)
                Image(systemName: isCompleted ? "checkmark.circle.fill" : "book.fill")
                    .foregroundColor(isCompleted ? .green : (isCurrent ? .blue : .secondary))
            }
            .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 4) {
                Text(lesson.displayTitle)
                    .font(.headline)
                    .foregroundColor(isCompleted ? .secondary : .primary)
                Text("\(lesson.estimatedMinutes) min")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            Spacer()
        }
        .padding(.vertical, 8)
        .opacity(isCompleted ? 0.9 : 1)
    }
}
