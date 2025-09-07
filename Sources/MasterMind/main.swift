import Foundation
import FoundationNetworking
import GameCore


var game = Game()
do {
    try await game.run()
} catch {
    print("❌ Error running game: \(error)")
}