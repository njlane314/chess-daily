# chess-daily

A SwiftUI starter for a Duolingo × NYT Games–style chess strategy app. It includes:
- A **Daily Strategy** puzzle flow (Wordle-like guesses with facet feedback).
- A minimal **board renderer** from FEN using Unicode pieces.
- A simple **content loader** (JSON) and **streak manager** (UserDefaults).
- Shareable **emoji grid** on completion.

## Quick start (Xcode 15+ / iOS 17+)

1. Create a new **iOS App** project in Xcode (e.g., *ChessDaily*).
2. Copy everything from this repo’s `App/` directory into your project.
3. Drag `Content/` into the Xcode navigator and **add to your app target** (Keep folder references).
4. Build & run on iOS 17+.

### Notes
- The board is display-only for the MVP (no move legality). That’s intentional for strategy quizzes.
- Content lives in `Content/daily/*.json`. Add one file per day, or keep a single `daily.json` list if you prefer.
- You can reskin the UI and deepen the curriculum without touching the core models.

## File map
```
App/
  ChessDailyApp.swift          # App entry
  ContentView.swift            # Tab shell
  Models/
    Lesson.swift               # Puzzle + option models
  Views/
    BoardView.swift            # FEN → board grid
    DailyStrategyView.swift    # Wordle-like daily flow
  Services/
    ContentStore.swift         # Loads JSON content
    ShareGrid.swift            # Emoji share text
    StreakManager.swift        # Simple streaks via UserDefaults
Content/
  daily/2025-09-05.json        # Example Daily Strategy puzzle
```

## License
MIT (see LICENSE)
