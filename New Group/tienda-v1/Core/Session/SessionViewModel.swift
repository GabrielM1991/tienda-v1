//
//  SessionViewModel.swift
//  tienda-v1
//
//  Created by Gabriel Mobilio on 23/4/26.
//

import Combine
import SwiftUI

class SessionViewModel: ObservableObject {
    @Published var isLogged: Bool = false
}
