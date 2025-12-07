//
//  JokeServiceProtocol.swift
//  Random Jokes
//
//  Created by ikhwan on 07/12/25.
//

protocol JokeServiceProtocol {
    func fetchRandomJoke() async throws -> Joke
}
