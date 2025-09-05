import SwiftUI

enum PieceType: Character { case k = "k", q = "q", r = "r", b = "b", n = "n", p = "p" }
enum PieceColor { case white, black }

struct Piece: Identifiable {
    let id = UUID()
    let type: PieceType
    let color: PieceColor
    var symbol: String {
        switch (type, color) {
        case (.k, .white): return "♔"; case (.q, .white): return "♕"
        case (.r, .white): return "♖"; case (.b, .white): return "♗"
        case (.n, .white): return "♘"; case (.p, .white): return "♙"
        case (.k, .black): return "♚"; case (.q, .black): return "♛"
        case (.r, .black): return "♜"; case (.b, .black): return "♝"
        case (.n, .black): return "♞"; case (.p, .black): return "♟︎"
        }
    }
}

struct Square: Identifiable { let id = UUID(); var piece: Piece? }

struct Board {
    var squares: [[Square]] // [rank][file], rank 0 = rank 1
    static func fromFEN(_ fen: String) -> Board {
        let parts = fen.split(separator: " ")
        let boardPart = parts.first ?? ""
        let ranks = boardPart.split(separator: "/")
        var rows: [[Square]] = []
        for rank in ranks {
            var row: [Square] = []
            for ch in rank {
                if let digit = ch.wholeNumberValue {
                    for _ in 0..<digit { row.append(Square(piece: nil)) }
                } else {
                    let isUpper = ch.isUppercase
                    let type = PieceType(rawValue: Character(ch.lowercased()))!
                    let color: PieceColor = isUpper ? .white : .black
                    row.append(Square(piece: Piece(type: type, color: color)))
                }
            }
            rows.append(row)
        }
        rows.reverse() // show white at bottom
        return Board(squares: rows)
    }
}

struct BoardView: View {
    let board: Board
    let light = Color(.systemGray6)
    let dark  = Color(.systemGray4)

    var body: some View {
        VStack(spacing: 0) {
            ForEach((0..<8).reversed(), id: \.self) { rank in
                HStack(spacing: 0) {
                    ForEach(0..<8, id: \.self) { file in
                        let sq = board.squares[rank][file]
                        ZStack {
                            Rectangle()
                                .fill(((rank + file) % 2 == 0) ? light : dark)
                            Text(sq.piece?.symbol ?? "").font(.system(size: 28))
                        }
                        .frame(width: 44, height: 44)
                    }
                }
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color.secondary.opacity(0.3)))
        .accessibilityLabel("Chess board from FEN")
    }
}
