//
//  File.swift
//  SpaceInvaders
//
//  Created by Hayden on 8/18/26.
//

import SwiftTUI


struct GameView: View {

    @Environment(\.requestTermination)
    private var requestTermination

    @State private var game = Game()

    var body: some View {
        Canvas(
            BoardDrawing(game: game),
            grid: .fullCell
        )
        .task { @MainActor in
             while !Task.isCancelled {
                 do {
                     try await Task.sleep(for: .milliseconds(100))
                 } catch {
                     return
                 }

                 game.next()
             }
         }
        .focusable()
        .onKeyPress { keyPress in
            if keyPress == KeyPress(.character("c"), modifiers: .ctrl) {
                _ = requestTermination()
                return .handled
            }

            guard keyPress.modifiers == [] else {
                return .ignored
            }

            switch keyPress.key {
            case .arrowLeft:
                game.movePlayer(.left)
                return .handled

            case .arrowRight:
                game.movePlayer(.right)
                return .handled

            default:
                return .ignored
            }
        }
    }
}
