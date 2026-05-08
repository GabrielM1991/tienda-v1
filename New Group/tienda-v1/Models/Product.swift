//
//  Product.swift
//  tienda-v1
//
//  Created by Gabriel Mobilio on 23/4/26.
//

import Foundation

struct Product: Identifiable {
    let id = UUID()
    let name: String
    let price: Double
}
