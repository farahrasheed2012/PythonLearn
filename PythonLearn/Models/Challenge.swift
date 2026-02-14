//
//  Challenge.swift
//  Python Learn
//

import Foundation

struct Challenge: Identifiable {
    let id: String
    let lessonId: String
    let title: String
    let difficulty: Difficulty
    let points: Int
    let question: String
    let options: [String]?
    let correctAnswer: String
    let explanation: String
    
    enum Difficulty: String, CaseIterable, Identifiable {
        case easy
        case medium
        case hard
        var id: String { rawValue }
        var displayName: String { rawValue.capitalized }
    }
}
