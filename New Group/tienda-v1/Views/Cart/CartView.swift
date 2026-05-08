//
//  CartView.swift
//  tienda-v1
//
//  Created by Gabriel Mobilio on 23/4/26.
//

import SwiftUI

struct CartView: View {
    
    @EnvironmentObject var cart: CartViewModel

    var body: some View {
        NavigationStack {
            List(cart.items) { item in
                HStack {
                    Text(item.name)
                    Spacer()
                    Text("$\(item.price, specifier: "%.2f")")
                }
            }
            .navigationTitle("Carrito")
        }
    }
}
