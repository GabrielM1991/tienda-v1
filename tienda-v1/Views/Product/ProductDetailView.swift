//
//  ProductDetailView.swift
//  tienda-v1
//
//  Created by Gabriel Mobilio on 4/5/26.
//

import SwiftUI

struct ProductDetailView: View {

    let product: Product
    @EnvironmentObject var cart: CartViewModel

    var body: some View {

        ScrollView {

            VStack(alignment: .leading, spacing: 20) {

                AsyncImage(url: URL(string: product.imageURL)) { image in
                    image
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: .infinity)
                        .frame(height: 250)
                } placeholder: {
                    ProgressView()
                }

                Text(product.name)
                    .font(.title)
                    .fontWeight(.bold)

                Text("$\(product.price)")
                    .font(.title2)
                    .foregroundColor(.gray)

                Text(product.description)
                    .font(.body)

                Button("Agregar al carrito") {
                   /* cart.add(product: Product(
                        name: product.name,
                        price: product.price,
                        imageURL: product.imageURL,
                        description: product.description
                    ))*/
                    cart.add(product: product)
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(.blue)
                .foregroundColor(.white)
                .cornerRadius(12)
            }
            .padding()
        }
        .navigationTitle("Detalle")
        .navigationBarTitleDisplayMode(.inline)
    }
}
