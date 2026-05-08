//
//  ProductRowView.swift
//  tienda-v1
//
//  Created by Gabriel Mobilio on 23/4/26.
//

import SwiftUI

struct ProductRowView: View {
    
    let product: Product

    var body: some View {
        HStack {
            Text(product.name)
            Spacer()
            Text("$\(product.price, specifier: "%.2f")")
        }
        .padding(.vertical, 8)
    }
}
