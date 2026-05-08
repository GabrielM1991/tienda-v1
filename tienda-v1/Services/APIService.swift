//
//  APIService.swift
//  tienda-v1
//
//  Created by Gabriel Mobilio on 3/5/26.
//

import Foundation

class APIService {

    func fetchProducts() async throws -> [ProductAPI] {

        guard let url = URL(string: "https://fakestoreapi.com/products") else {
            throw URLError(.badURL)
        }

        let (data, _) = try await URLSession.shared.data(from: url)

        let products = try JSONDecoder().decode([ProductAPI].self, from: data)

        return products
    }
}
