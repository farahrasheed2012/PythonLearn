//
//  Lesson.swift
//  Python Learn
//

import Foundation

struct Lesson: Identifiable {
    let id: String
    let number: Int
    let title: String
    let objective: String
    let estimatedMinutes: Int
    let conceptExplanation: String
    let codeExamples: [CodeExample]
    let keyTakeaways: [String]
    let nextLessonPreview: String?
    
    var displayTitle: String { "Lesson \(number): \(title)" }
}

struct CodeExample: Identifiable {
    let id: String
    let title: String
    let code: String
    let explanation: String
    let beforeAfterDescription: String?
}

struct LessonChallenge: Identifiable {
    let id: String
    let lessonId: String
    let type: ChallengeType
    let question: String
    let options: [String]? // for multiple choice
    let correctAnswer: String
    let explanation: String
    
    enum ChallengeType: String, Codable {
        case multipleChoice
        case predictOutput
        case codeCompletion
    }
}
