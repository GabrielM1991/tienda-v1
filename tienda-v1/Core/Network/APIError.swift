//
//  APIError.swift
//  tienda-v1
//
//  Created by Gabriel Mobilio on 5/5/26.
//

import Foundation

enum APIError: Error, LocalizedError {
    case invalidURL
    case invalidResponse
    case decodingError
    case unknown

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "URL inválida"
        case .invalidResponse:
            return "Respuesta inválida del servidor"
        case .decodingError:
            return "Error al procesar datos"
        case .unknown:
            return "Error desconocido"
        }
    }
}
