import SwiftTUI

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

enum MovementDirection {
    case left, right
}

struct Game: Equatable {
    let board: Board

    var player: Player
    var invaders: [Invader]
    var invaderDirection: MovementDirection = .left

    private var invadersOffset = 0

    init() {
        let width = 60
        let height = 24
        self.board = Board(width: width, height: height)
        self.player = Player(position: .init(x: width / 2, y: height - 1))

        self.invaders = stride(from: 10, to: width - 9, by: 2).flatMap { x in
            stride(from: 1, to: 6, by: 2).map { y in
                Invader(position: .init(x: x, y: y))
            }
        }
    }

    mutating func movePlayer(_ direction: MovementDirection) {
        switch direction {
        case .left:
            guard player.position.x > 1 else { return }
            player.position.x -= 1
        case .right:
            guard player.position.x < board.width - 1 else { return }
            player.position.x += 1
        }
    }

    mutating func next() {
        moveInvaders()
    }

    private mutating func moveInvaders() {
        // could be more efficient but ¯\_(ツ)_/¯
        guard
            let leftmost = invaders.min(by: {
                $0.position.x < $1.position.x
            }),
            let rightmost = invaders.max(by: {
                $0.position.x < $1.position.x
            })
        else {
            // game is over lol
            return
        }

        for index in invaders.indices {
            if leftmost.position.x == 1 {
                invaderDirection = .right
            } else if rightmost.position.x == board.width - 1 {
                invaderDirection = .left
            }

            switch invaderDirection {
            case .left:
                invaders[index].position.x -= 1
            case .right:
                invaders[index].position.x += 1
            }
        }
    }
}
