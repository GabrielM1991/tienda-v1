//
//  LoginView.swift
//  tienda-v1
//
//  Created by Gabriel Mobilio on 23/4/26.
//

import SwiftUI

struct LoginView: View {
    
    @EnvironmentObject var session : SessionViewModel
    
    @State private var email = ""
    @State private var password = ""
    
    
    var body: some View {
        VStack(spacing: 20) {

            Text("Login")
                .font(.largeTitle)

            TextField("Email", text: $email)
                .textFieldStyle(.roundedBorder)

            SecureField("Password", text: $password)
                .textFieldStyle(.roundedBorder)

            Button("Entrar") {
                session.isLogged = true
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(.blue)
            .foregroundStyle(Color.white)
            .cornerRadius(12)

        }
        .padding()
    }
}
