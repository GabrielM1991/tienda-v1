//
//  CartView.swift
//  tienda-v1
//
//  Created by Gabriel Mobilio on 23/4/26.
//
/*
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
*/
import SwiftUI

struct CartView: View {

    @EnvironmentObject var cart: CartViewModel

    var body: some View {

        NavigationStack {

            VStack {

                if cart.items.isEmpty {

                    VStack(spacing: 20) {
                        Image(systemName: "cart")
                            .font(.system(size: 60))
                            .foregroundColor(.gray)

                        Text("Tu carrito está vacío")
                            .font(.title3)
                    }

                } else {

                    List {
                        ForEach(cart.items) { item in
                            HStack {
                                VStack(alignment: .leading) {
                                    Text(item.name)
                                        .font(.headline)

                                    Text("$\(item.price)")
                                        .foregroundColor(.gray)
                                }

                                Spacer()
                            }
                        }
                        .onDelete(perform: cart.remove)
                    }

                    VStack(spacing: 10) {

                        HStack {
                            Text("Total:")
                                .font(.headline)

                            Spacer()

                            Text("$\(cart.total, specifier: "%.2f")")
                                .font(.headline)
                        }

                        Button("Vaciar carrito") {
                            cart.clearCart()
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(.red)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                    }
                    .padding()
                }
            }
            .navigationTitle("Carrito")
        }
    }
}
