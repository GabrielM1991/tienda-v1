//
//  ProfileView.swift
//  tienda-v1
//
//  Created by Gabriel Mobilio on 25/4/26.
//

import SwiftUI

struct ProfileView: View {

    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var session: SessionViewModel

    var body: some View {

        NavigationStack {
            VStack(spacing: 20) {

                Image(systemName: "person.circle.fill")
                    .font(.system(size: 80))

                Text("Gabriel")
                    .font(.title)

                Button("Cerrar") {
                    dismiss()
                }

                Button("Cerrar Sesión") {
                    session.isLogged = false
                    dismiss()
                }
                .foregroundColor(.red)
            }
            .padding()
            .navigationTitle("Perfil")
        }
    }
}

