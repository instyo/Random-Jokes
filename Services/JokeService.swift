//
//  JokeService.swift
//  Random Jokes
//
//  Created by ikhwan on 07/12/25.
//

import Foundation

final class JokeService: JokeServiceProtocol {
    private let client = APIClient()
    
    func fetchRandomJoke() async throws -> Joke {
        let urlString = "https://icanhazdadjoke.com/"
        guard let url = URL(string: urlString) else {
            throw APIError.invalidURL
        }
        
        var req = URLRequest(url: url)
        req.setValue("application/json", forHTTPHeaderField: "Accept")
        
        return try await client.get(req)
    }
}
