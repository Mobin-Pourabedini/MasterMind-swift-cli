import Foundation
import FoundationNetworking


struct GameStartResponse: Codable {
    let game_id: String
}

public struct GuessResult: Codable {
    public let black: Int   // correct number in correct position
    public let white: Int   // correct number in wrong position
}


enum APIError: Error {
    case invalidResponse
    case serverError(String)
}

enum GameError: Error {
    case gameNotStarted
}

public final class Game {
    private var gameId: String?
    private let baseURL = URL(string: "https://mastermind.darkube.app")!
    private let session = URLSession.shared
    private let decoder = JSONDecoder()
    
    public init() {}
    
    private func start() async throws {
        let url = baseURL.appendingPathComponent("game")
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        
        let (data, response) = try await session.data(for: request)
        guard let httpResponse = response as? HTTPURLResponse,
              (200..<300).contains(httpResponse.statusCode) else {
            throw APIError.invalidResponse
        }
        
        let result = try decoder.decode(GameStartResponse.self, from: data)
        self.gameId = result.game_id
    }
    
    private func guess(_ attempt: String) async throws -> GuessResult {
        guard let gameId = self.gameId else {
            throw GameError.gameNotStarted
        }
        
        let url = baseURL.appendingPathComponent("guess")
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        let body = ["game_id": gameId, "guess": attempt]
        request.httpBody = try JSONEncoder().encode(body)
        
        let (data, response) = try await session.data(for: request)
        guard let httpResponse = response as? HTTPURLResponse,
              (200..<300).contains(httpResponse.statusCode) else {
            throw APIError.invalidResponse
        }
        
        return try decoder.decode(GuessResult.self, from: data)
    }

    public func run() async throws {
        try await self.start()
        print("New Mastermind game started!")
        print("Enter your guesses (type 'quit' to exit):")
        
        while true {
            guard let input = readLine(), !input.isEmpty else {
                continue
            }
            
            if input.lowercased() == "quit" {
                print("Exiting game.")
                break
            }
            
            do {
                let result = try await self.guess(input)
                print("Black (correct position): \(result.black), White (wrong position): \(result.white)")
                
                if result.black == 4 {   // assuming 4-digit game
                    print("You cracked it! Game won!")
                    break
                }
            } catch GameError.gameNotStarted {
                print("Error: Game has not started.")
            } catch {
                print("Unexpected error: \(error)")
            }
        }
    }


}
