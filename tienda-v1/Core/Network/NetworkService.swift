//
//  NetworkService.swift
//  tienda-v1
//
//  Created by Gabriel Mobilio on 5/5/26.
//

import Foundation

protocol NetworkService {
    func fetch<T: Decodable>(url: String) async throws -> T
}
