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

        VStack {
            if vm.isLoading {
                List(0..<6) { _ in
                    HStack(spacing: 15) {

                        RoundedRectangle(cornerRadius: 8)
                            .fill(Color.gray.opacity(0.3))
                            .frame(width: 60, height: 60)

                        VStack(alignment: .leading, spacing: 8) {
                            RoundedRectangle(cornerRadius: 4)
                                .fill(Color.gray.opacity(0.3))
                                .frame(height: 14)

                            RoundedRectangle(cornerRadius: 4)
                                .fill(Color.gray.opacity(0.3))
                                .frame(width: 80, height: 14)
                        }

                        Spacer()
                    }
                    .redacted(reason: .placeholder)
                }
            } else {
                List(vm.products) { product in

                    NavigationLink {
                        ProductDetailView(product: product)
                    } label: {

                        HStack(spacing: 1) {

                            AsyncImage(url: URL(string: product.imageURL)) { image in
                                image
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 60, height: 60)
                            } placeholder: {
                                ProgressView()
                            }

                            VStack(alignment: .leading, spacing: 5) {
                                Text(product.name)
                                    .font(.headline)
                                    .lineLimit(2)

                                Text(product.price, format: .currency(code: "USD"))
                                    .font(.subheadline)
                                    .foregroundColor(.gray)
                            }

                            Spacer()

                            Button {
                                cart.add(product: product)
                            } label: {
                                Image(systemName: "plus")
                                    .font(.title2)
                            }
                            .buttonStyle(.borderedProminent)
                        }
                        .padding()
                        .background(Color(.systemBackground))
                        .cornerRadius(12)
                        .shadow(radius: 2)
                    }
                    .listRowSeparator(.hidden)
                }
                .listStyle(.plain)
            }
        }
        .navigationTitle("Productos")
        .task {
            await vm.loadProduct()
        }.alert("Error", isPresented: Binding(
            get: { vm.errorMessage != nil },
            set: { _ in vm.errorMessage = nil }
        )) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(vm.errorMessage ?? "")
        }
        
        
        
        
        
    }
}
