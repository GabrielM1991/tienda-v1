//
//  ProductsViewModel.swift
//  tienda-v1
//
//  Created by Gabriel Mobilio on 23/4/26.
//

import SwiftUI
import Combine
/*
class ProductsViewModel: ObservableObject{
    
    
    @Published var products: [Product] = [
        Product(name: "iPhone", price: 999),
        Product(name: "MacBook", price: 1999),
        Product(name: "AirPods", price: 199)
    ]

}*/
/*
 class ProductsViewModel: ObservableObject {
 
 @Published var products: [ProductAPI] = []
 @Published var isLoading = false
 
 
 func fetchProducts() async {
 
 guard let url = URL(string: "https://fakestoreapi.com/products") else {
 return
 }
 
 do {
 isLoading = true
 
 let (data, _) = try await URLSession.shared.data(from: url)
 
 let decoded = try JSONDecoder().decode([ProductAPI].self, from: data)
 
 await MainActor.run {
 self.products = decoded
 self.isLoading = false
 }
 
 } catch {
 print("Error:", error)
 isLoading = false
 }
 }
 }
 */


class ProductsViewModel: ObservableObject {
    @Published var products: [Product] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let repo: ProductRepository
    
    init(repo: ProductRepository = ProductRepository()){
        self.repo = repo
    }
    
    func loadProduct() async {
       isLoading = true
        errorMessage = nil
        do{
            products = try await repo.getProducts()
            
        }catch {
            errorMessage = error.localizedDescription
            
        }
        isLoading = false
    }
}




