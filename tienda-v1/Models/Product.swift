//
//  Product.swift
//  tienda-v1
//
//  Created by Gabriel Mobilio on 23/4/26.
//

import Foundation

struct Product: Identifiable, Codable {
    let id : UUID
    let name: String
    let price: Double
    let imageURL: String
    let description: String

    
    init(id: UUID = UUID(), name: String, price: Double, imageURL: String, description: String) {
        self.id = id
        self.name = name
        self.price = price
        self.imageURL = imageURL
        self.description = description

    }
    
}
