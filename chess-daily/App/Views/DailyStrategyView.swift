import SwiftUI

struct DailyStrategyView: View {
    @StateObject private var store = ContentStore()
    @State private var attempts: [Attempt] = []
    @State private var selected: Option? = nil
    @State private var solved = false
    @State private var showShare = false

    let maxAttempts = 5
    let streaks = StreakManager()

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            if let puzzle = store.todayPuzzle() {
                Text("Daily Strategy").font(.title2).bold()
                Text(puzzle.date).foregroundStyle(.secondary).font(.subheadline)

                BoardView(board: Board.fromFEN(puzzle.fen))
                    .accessibilityHidden(true)

                Text(puzzle.question).font(.headline)

                ForEach(puzzle.options) { option in
                    Button {
                        guard !solved && attempts.count < maxAttempts else { return }
                        grade(option: option, puzzle: puzzle)
                    } label: {
                        HStack {
                            Text(option.text)
                            Spacer()
                        }
                        .padding()
                        .background(RoundedRectangle(cornerRadius: 12).fill(Color(.secondarySystemBackground)))
                    }
                    .disabled(solved)
                }

                if !attempts.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Your Attempts").font(.subheadline).bold()
                        HStack(spacing: 6) {
                            ForEach(attempts) { att in
                                Text(symbol(for: att.result)).font(.title2)
                            }
                        }
                    }
                }

                if let selected = selected {
                    let explanation = puzzle.explain[selected.id] ?? ""
                    Text(explanation)
                        .foregroundStyle(color(for: result(of: selected, puzzle: puzzle)))
                        .padding(.top, 4)
                }

                Spacer()

                HStack {
                    Text("Streak: \(streaks.currentStreak())").font(.footnote).foregroundStyle(.secondary)
                    Spacer()
                    if solved {
                        Button {
                            showShare = true
                        } label: {
                            Label("Share", systemImage: "square.and.arrow.up")
                        }
                        .shareSheet(isPresented: $showShare, items: [ShareGrid.text(puzzle: puzzle, attempts: attempts)])
                    }
                }
            } else {
                Text("No puzzle found.").foregroundStyle(.secondary)
            }
        }
        .padding()
        .navigationTitle("Chess Daily")
    }

    private func grade(option: Option, puzzle: Puzzle) {
        selected = option
        let r = result(of: option, puzzle: puzzle)
        attempts.append(Attempt(optionId: option.id, result: r))
        if r == .correct {
            solved = true
            streaks.updateStreakOnSolve()
        } else if attempts.count >= maxAttempts {
            // exhausted
        }
    }

    private func result(of option: Option, puzzle: Puzzle) -> AttemptResult {
        if option.id == puzzle.correct { return .correct }
        if puzzle.near.contains(option.id) { return .near }
        return .miss
    }

    private func symbol(for r: AttemptResult) -> String {
        switch r {
        case .correct: return "🟩"
        case .near:    return "🟨"
        case .miss:    return "⬜️"
        }
    }

    private func color(for r: AttemptResult) -> Color {
        switch r {
        case .correct: return .green
        case .near:    return .yellow
        case .miss:    return .red
        }
    }
}

// Simple share sheet helper
fileprivate struct ShareSheet: UIViewControllerRepresentable {
    let activityItems: [Any]
    func makeUIViewController(context: Context) -> UIActivityViewController {
        UIActivityViewController(activityItems: activityItems, applicationActivities: nil)
    }
    func updateUIViewController(_ vc: UIActivityViewController, context: Context) {}
}

extension View {
    func shareSheet(isPresented: Binding<Bool>, items: [Any]) -> some View {
        background(ShareSheetPresenter(isPresented: isPresented, items: items))
    }
}

fileprivate struct ShareSheetPresenter: UIViewControllerRepresentable {
    @Binding var isPresented: Bool
    let items: [Any]

    func makeUIViewController(context: Context) -> UIViewController {
        return UIViewController()
    }

    func updateUIViewController(_ uiViewController: UIViewController, context: Context) {
        if isPresented && uiViewController.presentedViewController == nil {
            let vc = UIActivityViewController(activityItems: items, applicationActivities: nil)
            uiViewController.present(vc, animated: true) {
                isPresented = false
            }
        }
    }
}
