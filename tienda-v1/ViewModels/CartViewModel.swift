//
//  CartViewModel.swift
//  tienda-v1
//
//  Created by Gabriel Mobilio on 23/4/26.
//

import SwiftUI
import Combine

class CartViewModel: ObservableObject {

    @Published var items: [Product] = []{
        didSet {
            saveCart()
        }
    }
    private let key = "cart_items"
    
    init() {
        loadCart()
    }

    func add(product: Product) {
        items.append(product)
    }

    func remove(at offsets: IndexSet) {
        items.remove(atOffsets: offsets)
    }

    func clearCart() {
        items.removeAll()
    }

    var total: Double {
        items.reduce(0) { $0 + $1.price }
    }
    
    private func saveCart() {
            if let encoded = try? JSONEncoder().encode(items) {
                UserDefaults.standard.set(encoded, forKey: key)
            }
        }

        // 🔽 Cargar
        private func loadCart() {
            if let data = UserDefaults.standard.data(forKey: key),
               let decoded = try? JSONDecoder().decode([Product].self, from: data) {
                items = decoded
            }
        }
    
    
}

