//
//  ChallengeData.swift
//  Python Learn
//

import Foundation

enum ChallengeData {
    static let allChallenges: [Challenge] = [
        Challenge(id: "c1", lessonId: "1", title: "Understand print()", difficulty: .easy, points: 5, question: "What does print(\"Hi\") do?", options: ["Prints Hi on the screen", "Asks for input", "Defines a variable"], correctAnswer: "Prints Hi on the screen", explanation: "print() displays whatever is inside the parentheses."),
        Challenge(id: "c2", lessonId: "2", title: "Variable types", difficulty: .easy, points: 5, question: "Which is a string?", options: ["42", "\"hello\"", "True"], correctAnswer: "\"hello\"", explanation: "Strings are text in quotes."),
        Challenge(id: "c3", lessonId: "3", title: "Print multiple", difficulty: .medium, points: 10, question: "What does print(\"A\", \"B\") output?", options: ["AB", "A B", "A,B"], correctAnswer: "A B", explanation: "Commas in print() add a space between items."),
        Challenge(id: "c4", lessonId: "4", title: "Input type", difficulty: .easy, points: 5, question: "What type does input() return?", options: ["int", "string", "float"], correctAnswer: "string", explanation: "input() always returns a string."),
        Challenge(id: "c5", lessonId: "5", title: "Remainder", difficulty: .medium, points: 10, question: "What is 10 % 3?", options: ["1", "3", "0"], correctAnswer: "1", explanation: "% gives the remainder after division."),
        Challenge(id: "c6", lessonId: "7", title: "Condition", difficulty: .medium, points: 10, question: "Which runs when x is 5? if x > 3: or else:", options: ["if x > 3:", "else:"], correctAnswer: "if x > 3:", explanation: "5 > 3 is True, so the if block runs."),
        Challenge(id: "c7", lessonId: "8", title: "range(3)", difficulty: .easy, points: 5, question: "What values does range(3) give?", options: ["0,1,2", "1,2,3", "3"], correctAnswer: "0,1,2", explanation: "range(n) goes from 0 to n-1."),
        Challenge(id: "c8", lessonId: "10", title: "First item", difficulty: .easy, points: 5, question: "For list [\"a\",\"b\",\"c\"], what is list[0]?", options: ["a", "b", "c"], correctAnswer: "a", explanation: "Indexing starts at 0."),
        Challenge(id: "c9", lessonId: "11", title: "Return", difficulty: .medium, points: 10, question: "What does return do in a function?", options: ["Prints a value", "Sends a value back to the caller", "Stops the program"], correctAnswer: "Sends a value back to the caller", explanation: "return passes a value back to where the function was called."),
        Challenge(id: "c10", lessonId: "12", title: "Dictionary access", difficulty: .easy, points: 5, question: "For d = {\"x\": 1}, how do you get 1?", options: ["d(1)", "d[\"x\"]", "d.x"], correctAnswer: "d[\"x\"]", explanation: "Use square brackets with the key.")
    ]

    static func challenges(forLessonId id: String?) -> [Challenge] {
        guard let id = id else { return allChallenges }
        return allChallenges.filter { $0.lessonId == id }
    }
}
