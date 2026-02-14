// ChallengesView.swift - Python Learn
import SwiftUI

struct ChallengesView: View {
    @EnvironmentObject var progressStore: ProgressStore
    @State private var filterLessonId: String? = nil

    private var challenges: [Challenge] {
        ChallengeData.challenges(forLessonId: filterLessonId)
    }

    var body: some View {
        NavigationView {
            List {
                Section {
                    Picker("Filter", selection: $filterLessonId) {
                        Text("All").tag(nil as String?)
                        ForEach(LessonData.allLessons) { lesson in
                            Text(lesson.displayTitle).tag(Optional(lesson.id))
                        }
                    }
                    .pickerStyle(.menu)
                }
                Section(header: Text("Challenges")) {
                    ForEach(challenges) { challenge in
                        NavigationLink(destination: ChallengeDetailView(challenge: challenge)) {
                            ChallengeRowView(challenge: challenge, isCompleted: progressStore.isChallengeCompleted(challenge.id))
                        }
                    }
                }
            }
            .listStyle(.insetGrouped)
            .background(Color(UIColor.systemGroupedBackground))
            .navigationTitle("Challenges")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

struct ChallengeRowView: View {
    let challenge: Challenge
    let isCompleted: Bool

    private var difficultyColor: Color {
        switch challenge.difficulty {
        case .easy: return Color(UIColor.systemGreen)
        case .medium: return Color(UIColor.systemOrange)
        case .hard: return Color(UIColor.systemRed)
        }
    }

    var body: some View {
        HStack(spacing: AppLayout.padding) {
            Image(systemName: isCompleted ? "checkmark.circle.fill" : "puzzlepiece.extension.fill")
                .foregroundColor(isCompleted ? Color(UIColor.systemGreen) : difficultyColor)
            VStack(alignment: .leading, spacing: 4) {
                Text(challenge.title).font(.headline)
                HStack(spacing: 8) {
                    Text(challenge.difficulty.displayName).font(.caption).foregroundColor(.secondary)
                    Text("\(challenge.points) pts").font(.caption).foregroundColor(.secondary)
                }
            }
            Spacer()
        }
        .padding(.vertical, 8)
    }
}
