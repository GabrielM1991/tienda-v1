//
//  HomeView.swift
//  tienda-v1
//
//  Created by Gabriel Mobilio on 23/4/26.
//

/*
import SwiftUI

struct HomeView: View {

    var body: some View {
        TabView {
            
            ProductListView()
                .tabItem {
                    Label("Tienda", systemImage: "bag")
                }

            CartView()
                .tabItem {
                    Label("Carrito", systemImage: "cart")
                }
        }
    }
}
*/
import SwiftUI

struct HomeView: View {

    @State private var showProfile = false
    @EnvironmentObject var cart: CartViewModel
    var body: some View {

        NavigationStack {
            TabView {

                ProductListView()
                    .tabItem {
                        Label("Tienda", systemImage: "bag")
                    }

                CartView()
                    .tabItem {
                        Label("Carrito", systemImage: "cart")
                    }.badge(cart.items.count)
            }
            .navigationTitle("Mi Tienda")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showProfile = true
                    } label: {
                        Image(systemName: "person.circle")
                    }
                }
            }
            .sheet(isPresented: $showProfile) {
                ProfileView()
            }
        }
    }
}
