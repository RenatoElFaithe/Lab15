//
//  Book.swift
//  tecsupapp
//
//  Modelo de datos para los libros, compatible con Firestore sin Swift-specific.
//

import Foundation
import FirebaseFirestore // Solo necesitamos la importación base

struct Book: Identifiable, Codable {
    
    // Usamos 'id' como un String normal, en lugar de @DocumentID
    // Lo asignaremos manualmente en el ViewModel
    var id: String?
    
    // Propiedades del libro (deben coincidir con los campos en Firestore)
    let title: String
    let author: String
    let category: String
    let price: Double
    let imageUrl: String?
    
    // Campo para actualizar en tiempo real
    let stock: Int
    
    // Inicializador simple
    init(id: String? = nil, title: String, author: String, category: String, price: Double, imageUrl: String? = nil, stock: Int) {
        self.id = id
        self.title = title
        self.author = author
        self.category = category
        self.price = price
        self.imageUrl = imageUrl
        self.stock = stock
    }
}
