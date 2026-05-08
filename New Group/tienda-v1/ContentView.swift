//
//  ContentView.swift
//  tienda-v1
//
//  Created by Gabriel Mobilio on 23/4/26.
//

import SwiftUI

struct ContentView: View {
    
    @EnvironmentObject var session: SessionViewModel
    
    var body: some View {
        if session.isLogged {
            HomeView()
        } else {
            LoginView()
            }
        }
    }

