//
//  ProductAPI.swift
//  tienda-v1
//
//  Created by Gabriel Mobilio on 25/4/26.
//

import Foundation

struct ProductAPI: Identifiable, Decodable {
    let id: Int
    let title: String
    let price: Double
    let description: String
    let image: String
}
