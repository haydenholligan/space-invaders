import OSLog
import SwiftTUI

private let logger = Logger(
    subsystem: "SpaceInvaders",
    category: "Game"
)

@main
struct SpaceInvaders: App {
    var body: some Scene {
        WindowGroup("Space Invaders") {
            GameView()
        }
    }
}
