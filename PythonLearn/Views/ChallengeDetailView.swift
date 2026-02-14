//
//  ChallengeDetailView.swift
//  Python Learn
//

import SwiftUI

struct ChallengeDetailView: View {
    let challenge: Challenge
    @EnvironmentObject var progressStore: ProgressStore
    @EnvironmentObject var settingsStore: SettingsStore
    @State private var selectedOption: String?
    @State private var showResult = false
    @State private var isCorrect = false

    private var difficultyColor: Color {
        switch challenge.difficulty {
        case .easy: return Color(UIColor.systemGreen)
        case .medium: return Color(UIColor.systemOrange)
        case .hard: return Color(UIColor.systemRed)
        }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppLayout.paddingVertical) {
                HStack {
                    Text(challenge.difficulty.displayName)
                        .font(.caption)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(difficultyColor.opacity(0.2))
                        .clipShape(Capsule())
                    Text("\(challenge.points) points")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                Text(challenge.question)
                    .font(.body)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(AppLayout.padding)
                    .background(Color(UIColor.secondarySystemGroupedBackground))
                    .clipShape(RoundedRectangle(cornerRadius: AppLayout.cornerRadius))
                if let options = challenge.options {
                    ForEach(options, id: \.self) { option in
                        Button {
                            selectedOption = option
                        } label: {
                            HStack {
                                Text(option)
                                    .foregroundColor(.primary)
                                Spacer()
                                if selectedOption == option {
                                    Image(systemName: "checkmark.circle.fill")
                                        .foregroundColor(Color(UIColor.systemBlue))
                                }
                            }
                            .padding(AppLayout.padding)
                            .background(selectedOption == option ? Color(UIColor.systemBlue).opacity(0.1) : Color(UIColor.tertiarySystemGroupedBackground))
                            .clipShape(RoundedRectangle(cornerRadius: AppLayout.cornerRadius))
                        }
                        .buttonStyle(.plain)
                        .disabled(showResult)
                    }
                }
                if showResult {
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Image(systemName: isCorrect ? "checkmark.circle.fill" : "xmark.circle.fill")
                                .foregroundColor(isCorrect ? Color(UIColor.systemGreen) : Color(UIColor.systemRed))
                            Text(isCorrect ? "Correct!" : "Not quite")
                                .font(.headline)
                        }
                        Text(challenge.explanation)
                            .font(.body)
                            .foregroundColor(.secondary)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(AppLayout.padding)
                    .background(Color(UIColor.secondarySystemGroupedBackground))
                    .clipShape(RoundedRectangle(cornerRadius: AppLayout.cornerRadius))
                }
                Button {
                    guard let selected = selectedOption else { return }
                    showResult = true
                    isCorrect = selected == challenge.correctAnswer
                    if isCorrect {
                        progressStore.completeChallenge(id: challenge.id, points: challenge.points)
                        if settingsStore.hapticEnabled {
                            UIImpactFeedbackGenerator(style: .medium).impactOccurred()
                        }
                    }
                } label: {
                    Text("Check answer")
                        .frame(maxWidth: .infinity)
                        .frame(height: AppLayout.buttonHeight)
                }
                .buttonStyle(.borderedProminent)
                .disabled(selectedOption == nil || showResult)
            }
            .padding(AppLayout.padding)
        }
        .background(Color(UIColor.systemGroupedBackground))
        .navigationTitle(challenge.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}
