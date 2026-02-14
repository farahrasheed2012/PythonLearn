// LessonDetailView.swift - Python Learn
import SwiftUI

struct LessonDetailView: View {
    let lesson: Lesson
    @EnvironmentObject var progressStore: ProgressStore
    @EnvironmentObject var settingsStore: SettingsStore

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppLayout.paddingVertical) {
                lessonHeader
                conceptSection
                codeExamplesSection
                takeawaysSection
                continueButton
            }
            .padding(AppLayout.padding)
        }
        .background(Color(UIColor.systemGroupedBackground))
        .navigationTitle(lesson.title)
        .navigationBarTitleDisplayMode(.inline)
    }

    private var lessonHeader: some View {
        VStack(alignment: .leading, spacing: AppLayout.paddingSmall) {
            Text("Lesson \(lesson.number)").font(.caption).foregroundColor(.secondary)
            Text(lesson.title).font(.title2).fontWeight(.bold)
            Text(lesson.objective).font(.body).foregroundColor(.secondary)
            HStack(spacing: 4) {
                Image(systemName: "clock")
                Text("\(lesson.estimatedMinutes) min").font(.caption)
            }.foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(AppLayout.padding)
        .background(Color(UIColor.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: AppLayout.cornerRadius))
    }

    private var conceptSection: some View {
        VStack(alignment: .leading, spacing: AppLayout.paddingSmall) {
            Text("Concept").font(.headline)
            Text(lesson.conceptExplanation).font(.body)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(AppLayout.padding)
        .background(Color(UIColor.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: AppLayout.cornerRadius))
    }

    private var codeExamplesSection: some View {
        VStack(alignment: .leading, spacing: AppLayout.cardSpacing) {
            Text("Code examples").font(.headline)
            ForEach(lesson.codeExamples) { ex in
                VStack(alignment: .leading, spacing: AppLayout.paddingSmall) {
                    Text(ex.title).font(.subheadline).fontWeight(.semibold)
                    Text(ex.code)
                        .font(.system(.body, design: .monospaced))
                        .padding(AppLayout.padding)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color(UIColor.tertiarySystemGroupedBackground))
                        .clipShape(RoundedRectangle(cornerRadius: AppLayout.cornerRadius))
                    Text(ex.explanation).font(.caption).foregroundColor(.secondary)
                }
                .padding(AppLayout.padding)
                .background(Color(UIColor.secondarySystemGroupedBackground))
                .clipShape(RoundedRectangle(cornerRadius: AppLayout.cornerRadius))
            }
        }
    }

    private var takeawaysSection: some View {
        VStack(alignment: .leading, spacing: AppLayout.paddingSmall) {
            Text("Key takeaways").font(.headline)
            ForEach(lesson.keyTakeaways, id: \.self) { takeaway in
                HStack(alignment: .top, spacing: 8) {
                    Image(systemName: "checkmark.circle.fill").foregroundColor(Color(UIColor.systemGreen))
                    Text(takeaway).font(.body)
                }
            }
            if let preview = lesson.nextLessonPreview {
                Text(preview).font(.caption).foregroundColor(.secondary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(AppLayout.padding)
        .background(Color(UIColor.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: AppLayout.cornerRadius))
    }

    private var continueButton: some View {
        Button {
            progressStore.completeLesson(id: lesson.id)
            if settingsStore.hapticEnabled { UIImpactFeedbackGenerator(style: .medium).impactOccurred() }
        } label: {
            HStack {
                Text(progressStore.isLessonCompleted(lesson.id) ? "Completed" : "Mark as complete")
                Image(systemName: progressStore.isLessonCompleted(lesson.id) ? "checkmark.circle.fill" : "checkmark.circle")
            }
            .frame(maxWidth: .infinity)
            .frame(height: AppLayout.buttonHeight)
        }
        .buttonStyle(.borderedProminent)
        .disabled(progressStore.isLessonCompleted(lesson.id))
    }
}
