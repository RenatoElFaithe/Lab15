//
//  BookSearchResult.swift
//  tecsupapp
//
//  Created by Alumno Tecsup on 20/11/25.
//

import Foundation

struct BookSearchResult: Decodable {
    let total: String
    let page: String
    let books: [BookResponse]
}

struct BookResponse: Decodable, Identifiable {
    var id: String { isbn13 }
    let title: String
    let subtitle: String
    let isbn13: String
    let price: String
    let image: String
    let url: String
}
