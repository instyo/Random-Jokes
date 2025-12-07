//
//  APIError.swift
//  Random Jokes
//
//  Created by ikhwan on 07/12/25.
//

enum APIError : Error {
    case invalidURL
    case invalidResponse
    case decodingFailed
}
