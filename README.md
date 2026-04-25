# Java ADT Trainer

Java ADT Trainer is a native SwiftUI iOS app for memorizing Java abstract data types, methods, time complexities, and code patterns.

## Run In Simulator

1. Open `JavaADTTrainer.xcodeproj` in Xcode.
2. Select the `JavaADTTrainer` scheme.
3. Choose an iPhone simulator running iOS 17 or newer.
4. Press Run.

## What Is Included

- Topic library for Arrays, Linked Lists, Stacks, Queues, HashMaps, Trees, Heaps, Graphs, and OOP Concepts.
- Flashcard study mode with tap-to-flip animation and Again/Hard/Good/Easy ratings.
- Quiz mode with answer highlighting and saved scores.
- Code pattern viewer with Java snippets and explanations.
- UserDefaults progress persistence for cards studied, quiz history, weak topics, due dates, and daily streak.

## Data Files

The app reads bundled JSON from `JavaADTTrainer/Resources`:

- `topics.json`
- `flashcards.json`
- `quizzes.json`

The app validates topic references and quiz option counts at load time.
