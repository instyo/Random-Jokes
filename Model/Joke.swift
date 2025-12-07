//
//  Joke.swift
//  Random Jokes
//
//  Created by ikhwan on 07/12/25.
//

import Foundation

// MARK: - Joke
struct Joke: Codable {
    let id, joke: String
    let status: Int
}
