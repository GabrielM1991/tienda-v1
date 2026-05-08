//
//  ProductListView.swift
//  tienda-v1
//
//  Created by Gabriel Mobilio on 23/4/26.
//
/*
import SwiftUI

struct ProductListView: View {
    
    @StateObject var vm = ProductsViewModel()
    @EnvironmentObject var cart: CartViewModel

    var body: some View {
       NavigationStack {
            List(vm.products) { product in
                ProductRowView(product: product)
                    .onTapGesture {
                        cart.add(product: product)
                    }
            }
            .navigationTitle("Productos")
        }
       
  /*      NavigationStack{
            List(vm.products) { product in
                NavigationLink(product.name){
                    ProductRowView(product: product)
                }
            }
        }
   */
    }
}
*/
import SwiftUI

struct ProductListView: View {

    @StateObject var vm = ProductsViewModel()
    @EnvironmentObject var cart: CartViewModel

    var body: some View {

        NavigationStack {

            Group {

                if vm.isLoading {
                    ProgressView("Cargando productos...")
                } else {
                    List(vm.products) { product in

                        HStack {

                            AsyncImage(url: URL(string: product.image)) { image in
                                image
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 60, height: 60)
                            } placeholder: {
                                ProgressView()
                            }

                            VStack(alignment: .leading) {
                                Text(product.title)
                                    .font(.headline)
                                    .lineLimit(2)

                                Text("$\(product.price)")
                                    .foregroundColor(.gray)
                            }

                            Spacer()

                            Button("Agregar") {
                                cart.add(product: Product(
                                    name: product.title,
                                    price: product.price
                                ))
                            }
                        }
                    }
                }
            }
            .navigationTitle("Productos")
        }
        .task {
            await vm.fetchProducts()
        }
    }
}
