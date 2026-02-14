//
//  LessonData.swift
//  Python Learn
//  Content for all 12 lessons.
//

import Foundation

enum LessonData {
    static let allLessons: [Lesson] = [
        Lesson(
            id: "1",
            number: 1,
            title: "Introduction to Python",
            objective: "Understand what Python is and how we write code.",
            estimatedMinutes: 10,
            conceptExplanation: "Python is a programming language that lets you tell the computer what to do. People use it for games, websites, and learning. You write instructions in a special way the computer understands.",
            codeExamples: [
                CodeExample(id: "1a", title: "Your first line", code: "print(\"Hello, world!\")", explanation: "print() shows text on the screen. The text goes inside quotes.", beforeAfterDescription: "Before: nothing. After: Hello, world! appears.")
            ],
            keyTakeaways: ["Python is a programming language.", "We use print() to show output.", "Text in code goes in quotes."],
            nextLessonPreview: "Next: Variables and Data Types"
        ),
        Lesson(
            id: "2",
            number: 2,
            title: "Variables and Data Types",
            objective: "Learn to store information in variables and use different data types.",
            estimatedMinutes: 12,
            conceptExplanation: "A variable is like a labeled box. You put a value in it and use the label to get it back. Python has types: numbers (int, float), text (string), and true/false (bool).",
            codeExamples: [
                CodeExample(id: "2a", title: "Creating variables", code: "name = \"Soha\"\nage = 12\nheight = 5.2", explanation: "We assign values with =. name is a string, age is an integer, height is a float.", beforeAfterDescription: nil)
            ],
            keyTakeaways: ["Variables store values.", "Use = to assign.", "Types: int, float, string, bool."],
            nextLessonPreview: "Next: Printing and Output"
        ),
        Lesson(
            id: "3",
            number: 3,
            title: "Printing and Output",
            objective: "Use print() with different data and combine text.",
            estimatedMinutes: 10,
            conceptExplanation: "print() can show text, numbers, or variables. You can combine pieces with + or separate them with commas.",
            codeExamples: [
                CodeExample(id: "3a", title: "Printing variables", code: "name = \"Soha\"\nprint(\"Hi,\", name)", explanation: "Commas in print() add a space between items.", beforeAfterDescription: "Output: Hi, Soha")
            ],
            keyTakeaways: ["print() displays output.", "Use commas or + to combine.", "Strings go in quotes."],
            nextLessonPreview: "Next: Getting Input"
        ),
        Lesson(
            id: "4",
            number: 4,
            title: "Getting Input",
            objective: "Get input from the user and use it in your program.",
            estimatedMinutes: 12,
            conceptExplanation: "input() pauses the program and waits for the user to type. Whatever they type is returned as a string. You can convert it to a number with int() or float().",
            codeExamples: [
                CodeExample(id: "4a", title: "Asking for input", code: "name = input(\"What is your name? \")\nprint(\"Hello,\", name)", explanation: "input() shows a prompt and returns the user's text.", beforeAfterDescription: nil)
            ],
            keyTakeaways: ["input() gets user text.", "Result is always a string.", "Use int() or float() for numbers."],
            nextLessonPreview: "Next: Math Operations"
        ),
        Lesson(
            id: "5",
            number: 5,
            title: "Math Operations",
            objective: "Use arithmetic operators and understand order of operations.",
            estimatedMinutes: 12,
            conceptExplanation: "Python can do math: + - * / (division), // (integer division), % (remainder), ** (power). Operations follow the same order as in math class.",
            codeExamples: [
                CodeExample(id: "5a", title: "Basic math", code: "a = 10\nb = 3\nprint(a + b)   # 13\nprint(a // b)  # 3\nprint(a % b)   # 1", explanation: "// gives whole number division; % gives the remainder.", beforeAfterDescription: nil)
            ],
            keyTakeaways: ["+, -, *, /, //, %, **", "Order of operations applies.", "Use variables to store results."],
            nextLessonPreview: "Next: Working with Strings"
        ),
        Lesson(
            id: "6",
            number: 6,
            title: "Working with Strings",
            objective: "Use string methods and slicing.",
            estimatedMinutes: 14,
            conceptExplanation: "Strings have methods like .upper(), .lower(), .replace(). You can get length with len() and parts with indexing and slicing.",
            codeExamples: [
                CodeExample(id: "6a", title: "String methods", code: "s = \"Hello\"\nprint(s.upper())   # HELLO\nprint(s.lower())   # hello\nprint(len(s))      # 5", explanation: "Methods are called with a dot. len() is a built-in function.", beforeAfterDescription: nil)
            ],
            keyTakeaways: [".upper(), .lower(), .replace()", "len() gives length.", "Slicing: s[0:3] gets first 3 chars."],
            nextLessonPreview: "Next: If Statements"
        ),
        Lesson(
            id: "7",
            number: 7,
            title: "If Statements (Conditionals)",
            objective: "Make decisions in code with if, elif, and else.",
            estimatedMinutes: 14,
            conceptExplanation: "Programs often need to choose. Use if for a condition, elif for more options, else for the default. Indentation is important in Python!",
            codeExamples: [
                CodeExample(id: "7a", title: "if/else", code: "age = 12\nif age >= 13:\n    print(\"You can join\")\nelse:\n    print(\"Come back later\")", explanation: "The code under if/else is indented. Only one block runs.", beforeAfterDescription: "Output: Come back later")
            ],
            keyTakeaways: ["if, elif, else", "Indentation matters.", "Use ==, !=, <, >, <=, >="],
            nextLessonPreview: "Next: For Loops"
        ),
        Lesson(
            id: "8",
            number: 8,
            title: "For Loops",
            objective: "Repeat actions with for loops and range().",
            estimatedMinutes: 12,
            conceptExplanation: "A for loop repeats code for each item in a sequence. range(n) gives 0, 1, ..., n-1. You can loop over lists too.",
            codeExamples: [
                CodeExample(id: "8a", title: "Loop with range", code: "for i in range(3):\n    print(\"Count:\", i)", explanation: "i takes each value 0, 1, 2. The indented code runs each time.", beforeAfterDescription: "Output: Count: 0, Count: 1, Count: 2")
            ],
            keyTakeaways: ["for item in sequence:", "range(n) gives 0 to n-1.", "Indent the loop body."],
            nextLessonPreview: "Next: While Loops"
        ),
        Lesson(
            id: "9",
            number: 9,
            title: "While Loops",
            objective: "Repeat until a condition is false; use break and continue.",
            estimatedMinutes: 12,
            conceptExplanation: "while repeats as long as the condition is True. break exits the loop early; continue skips to the next iteration.",
            codeExamples: [
                CodeExample(id: "9a", title: "while loop", code: "n = 0\nwhile n < 3:\n    print(n)\n    n = n + 1", explanation: "n increases until it is 3; then the condition is false and the loop stops.", beforeAfterDescription: "Output: 0, 1, 2")
            ],
            keyTakeaways: ["while condition:", "Update the condition or use break.", "continue skips to next iteration."],
            nextLessonPreview: "Next: Lists and Arrays"
        ),
        Lesson(
            id: "10",
            number: 10,
            title: "Lists and Arrays",
            objective: "Create and use lists: indexing, slicing, and methods.",
            estimatedMinutes: 14,
            conceptExplanation: "A list holds multiple values in order. Use [ ] to create one. Indexing starts at 0. Methods like .append() and .remove() change the list.",
            codeExamples: [
                CodeExample(id: "10a", title: "List basics", code: "fruits = [\"apple\", \"banana\", \"cherry\"]\nprint(fruits[0])   # apple\nfruits.append(\"date\")\nprint(len(fruits))  # 4", explanation: "Index 0 is first item. append() adds to the end.", beforeAfterDescription: nil)
            ],
            keyTakeaways: ["Lists use [ ].", "Index from 0.", ".append(), .remove(), .pop()"],
            nextLessonPreview: "Next: Functions"
        ),
        Lesson(
            id: "11",
            number: 11,
            title: "Functions",
            objective: "Define and call functions with parameters and return values.",
            estimatedMinutes: 16,
            conceptExplanation: "A function is a reusable block of code. You define it with def, give it parameters, and optionally return a value. Variables inside are local unless you say global.",
            codeExamples: [
                CodeExample(id: "11a", title: "Defining a function", code: "def greet(name):\n    return \"Hello, \" + name\nprint(greet(\"Soha\"))", explanation: "def names the function. return sends a value back. We call it with greet(\"Soha\").", beforeAfterDescription: "Output: Hello, Soha")
            ],
            keyTakeaways: ["def name(params):", "return sends a value.", "Call with function_name(args)."],
            nextLessonPreview: "Next: Dictionaries"
        ),
        Lesson(
            id: "12",
            number: 12,
            title: "Dictionaries",
            objective: "Store key-value pairs and use dictionary methods.",
            estimatedMinutes: 14,
            conceptExplanation: "A dictionary maps keys to values. Use { } and key: value. Access with dict[key]. Useful for storing labeled data.",
            codeExamples: [
                CodeExample(id: "12a", title: "Dictionary basics", code: "person = {\"name\": \"Soha\", \"age\": 12}\nprint(person[\"name\"])  # Soha\nperson[\"grade\"] = 7", explanation: "Keys are unique. Add or change with dict[key] = value.", beforeAfterDescription: nil)
            ],
            keyTakeaways: ["Dictionaries use { key: value }.", "Access with dict[key].", "Keys must be unique."],
            nextLessonPreview: nil
        )
    ]
    
    static func lesson(byId id: String) -> Lesson? {
        allLessons.first { $0.id == id }
    }
    
    static func nextLesson(afterId id: String) -> Lesson? {
        guard let idx = allLessons.firstIndex(where: { $0.id == id }), idx + 1 < allLessons.count else { return nil }
        return allLessons[idx + 1]
    }
}
