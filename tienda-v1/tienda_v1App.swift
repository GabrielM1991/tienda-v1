//
//  tienda_v1App.swift
//  tienda-v1
//
//  Created by Gabriel Mobilio on 23/4/26.
//


import SwiftUI

@main
struct tienda_v1App: App {
    
    @StateObject var session = SessionViewModel()
    @StateObject var cart = CartViewModel()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(session)
                .environmentObject(cart)
        }
    }
}
