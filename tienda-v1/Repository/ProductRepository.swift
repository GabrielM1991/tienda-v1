//
//  ProductRepository.swift
//  tienda-v1
//
//  Created by Gabriel Mobilio on 5/5/26.
//

import Foundation

class ProductRepository {

    private let network: NetworkService
    private let baseURL = "https://fakestoreapi.com/products"

    init(network: NetworkService = DefaultNetworkService()) {
        self.network = network
    }

    func getProducts() async throws -> [Product] {

        let apiProducts: [ProductAPI] = try await network.fetch(url: baseURL)

        // 🔥 Transformación API → App Model
        return apiProducts.map {
            Product(
                name: $0.title,
                price: $0.price,
                imageURL: $0.image,
                description: $0.description
            )
        }
    }
}
