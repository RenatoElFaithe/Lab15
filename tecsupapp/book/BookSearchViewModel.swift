//
//  BookSearchViewModel.swift
//  tecsupapp
//
//  Created by Alumno Tecsup on 20/11/25.
//

import Foundation
import Combine

class BookSearchViewModel: ObservableObject {
    
    @Published var books: [BookResponse] = []
    private let service = BookService()
    
    func loadBooks() {
        service.fetchBook { [weak self] books in
            DispatchQueue.main.async {
                self?.books = books
            }
        }
    }
    
}
