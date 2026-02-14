# Python Learn

An iOS app that teaches 12-year-olds Python coding concepts through visual lessons and challenges. **No Python code is executed**—learning is through explanations, code examples, and quizzes.

## Design

- **Apple HIG**: System colors, SF font, 16pt padding, 12pt radius, 44pt+ touch targets.
- **Tabs**: Home, Lessons, Challenges, Progress, Settings.
- **12 lessons**: Intro to Python → Variables → Print → Input → Math → Strings → If → For → While → Lists → Functions → Dictionaries.
- **Challenges**: Multiple-choice quizzes per topic with points and difficulty (Easy/Medium/Hard).

## Setup in Xcode

1. Open Xcode and choose **File → New → Project**.
2. Select **iOS → App**. Click Next.
3. Product Name: **PythonLearn**, Interface: **SwiftUI**, Language: **Swift**, Storage: **None**. Create.
4. In the Project Navigator, **delete** the default `ContentView.swift` and `PythonLearnApp.swift` (and any other generated files you don’t need).
5. **File → Add Files to "PythonLearn"** and select the **PythonLearn** folder (the one containing `App`, `Models`, `Views`, `Data`, `Info.plist`). Check **Copy items if needed** and **Create groups**. Ensure the app target is checked.
6. In **Build Settings**, set **iOS Deployment Target** to **15.0** or higher.
7. In the target’s **General** tab, set **Main Interface** to empty (SwiftUI uses `@main`).
8. Build and run (⌘R).

## Structure

- `App/` – `PythonLearnApp.swift`, `ContentView.swift`, `AppLayout.swift`
- `Models/` – `Lesson`, `Challenge`, `ProgressStore`, `SettingsStore`
- `Views/` – `HomeView`, `LessonsView`, `LessonDetailView`, `ChallengesView`, `ChallengeDetailView`, `ProgressTabView`, `SettingsView`
- `Data/` – `LessonData`, `ChallengeData`

## Requirements

- Xcode 14+
- iOS 15+
