//
//  DefaultNetworkService.swift
//  tienda-v1
//
//  Created by Gabriel Mobilio on 5/5/26.
//

import Foundation

class DefaultNetworkService: NetworkService {

    func fetch<T: Decodable>(url: String) async throws -> T {

        guard let url = URL(string: url) else {
            throw APIError.invalidURL
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let http = response as? HTTPURLResponse,
              (200...299).contains(http.statusCode) else {
            throw APIError.invalidResponse
        }

        do {
            return try JSONDecoder().decode(T.self, from: data)
        } catch {
            throw APIError.decodingError
        }
    }
    
    func fetchWithRetry<T: Decodable>(
        url: String,
        retries: Int = 2
    ) async throws -> T {

        do {
            return try await fetch(url: url)
        } catch {
            if retries > 0 {
                return try await fetchWithRetry(url: url, retries: retries - 1)
            } else {
                throw error
            }
        }
    }
}
