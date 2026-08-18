import SwiftTUI

@main
struct SpaceInvaders: App {
    var body: some Scene {
        WindowGroup("Space Invaders") {
            GameView()
        }
    }
}

struct GameView: View {
    @State private var game = Game()

    var body: some View {
          Canvas(
              BoardDrawing(game: game),
              grid: .fullCell
          )
    }
}

struct BoardDrawing: CanvasDrawing, Equatable {
    let game: Game

    func draw(into context: inout CanvasContext) {
        drawTopWall(into: &context)
        drawBottomWall(into: &context)
        drawLeftWall(into: &context)
        drawRightWall(into: &context)

        for invader in game.invaders {
            drawInvader(at: invader.position, into: &context)
        }

        drawPlayer(into: &context)
    }

    private func drawTopWall(into context: inout CanvasContext) {
        for x in 1..<game.board.width {
            context.setCell(
                at: CellPoint(
                    x: x,
                    y: 0
                ),
                character: "─",
                foreground: .white
            )
        }
    }

    private func drawBottomWall(into context: inout CanvasContext) {
        for x in 1..<game.board.width {
            context.setCell(
                at: CellPoint(
                    x: x,
                    y: game.board.height
                ),
                character: "─",
                foreground: .white
            )
        }
    }

    private func drawLeftWall(into context: inout CanvasContext) {
        for y in 1..<game.board.height {
            context.setCell(
                at: CellPoint(
                    x: 0,
                    y: y
                ),
                character: "│",
                foreground: .white
            )
        }
    }

    private func drawRightWall(into context: inout CanvasContext) {
        for y in 1..<game.board.height {
            context.setCell(
                at: CellPoint(
                    x: game.board.width,
                    y: y
                ),
                character: "│",
                foreground: .white
            )
        }
    }

    private func drawInvader(at position: Position, into context: inout CanvasContext) {
        context.setCell(
            at: CellPoint(
                x: position.x,
                y: position.y
            ),
            character: "O",
            foreground: .green
        )
    }

    private func drawPlayer(into context: inout CanvasContext) {
        context.setCell(
            at: CellPoint(
                x: game.player.position.x,
                y: game.player.position.y
            ),
            character: "^",
            foreground: .blue
        )
    }
  }


 struct Board: Equatable {
    let width: Int
    let height: Int

    func contains(_ position: Position) -> Bool {
        position.x >= 1 && position.x < (width - 1) &&
        position.y >= 1 && position.y < (height - 1)
    }
}

 struct Position: Equatable {
    var x: Int
    var y: Int
}

 struct Player: Equatable {
    var position: Position
}

 struct Invader: Equatable {
    var position: Position
}

struct Game: Equatable {
    let board: Board

    var player: Player
    var invaders: [Invader]

    init() {
        let width = 60
        let height = 24
        self.board = Board(width: 60, height: 24)
        self.player = Player(position: .init(x: width / 2, y: height - 1))
        
        self.invaders = stride(from: 10, to: width - 9, by: 2).flatMap { x in
            stride(from: 1, to: 6, by: 2).map { y in
                Invader(position: .init(x: x, y: y))
            }
        }
    }
}
