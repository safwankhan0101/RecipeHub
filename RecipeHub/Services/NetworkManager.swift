//
//  NetworkManager.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//

import Foundation

enum NetworkError: Error {

    case invalidURL
    case invalidResponse
    case invalidStatusCode
    case decodingError

}

final class NetworkManager {

    static let shared = NetworkManager()

    private init() { }

    func fetch<T: Decodable>(
        urlString: String,
        type: T.Type
    ) async throws -> T {

        guard let url = URL(string: urlString) else {
            throw NetworkError.invalidURL
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let response = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }

        guard 200...299 ~= response.statusCode else {
            throw NetworkError.invalidStatusCode
        }

        do {

            let decoder = JSONDecoder()

            return try decoder.decode(type, from: data)

        } catch {

            throw NetworkError.decodingError

        }

    }

}
