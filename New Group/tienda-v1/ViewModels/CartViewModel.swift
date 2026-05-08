//
//  CartViewModel.swift
//  tienda-v1
//
//  Created by Gabriel Mobilio on 23/4/26.
//

import SwiftUI
import Combine


class CartViewModel: ObservableObject {
    
    @Published var items: [Product] = []

    func add(product: Product) {
        items.append(product)
    }
}
