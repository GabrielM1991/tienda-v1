//
//  User.swift
//  tienda-v1
//
//  Created by Gabriel Mobilio on 23/4/26.
//
 import Foundation

struct User: Identifiable, Decodable {
    let id: Int
    let name: String
    let email: String
}
