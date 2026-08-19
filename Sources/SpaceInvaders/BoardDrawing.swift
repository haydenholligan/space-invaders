//
//  File.swift
//  SpaceInvaders
//
//  Created by Hayden on 8/18/26.
//

import SwiftTUI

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
