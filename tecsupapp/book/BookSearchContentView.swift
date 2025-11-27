//
//  BookSearchContentView.swift
//  tecsupapp
//
//  Created by Alumno Tecsup on 20/11/25.
//

import SwiftUI

struct BookSearchContentView: View {
    
    @StateObject private var viewModel = BookSearchViewModel()
    
    var body: some View {
        NavigationView {
            List(viewModel.books) { book in
                HStack(alignment: .top) {
                    AsyncImage(url: URL(string: book.image)) { image in
                        image.resizable()
                    } placeholder: {
                        ProgressView()
                    }
                    .frame(width: 60, height: 90)
                    .cornerRadius(8)
                    
                    VStack(alignment: .leading) {
                        Text(book.title)
                            .font(.headline)
                        Text(book.subtitle)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                        Text(book.price)
                            .font(.caption)
                            .foregroundColor(.green)
                    }
                    
                }
                .padding(.vertical, 4)
            }
            .navigationTitle("Libros de MongoDB")
            .onAppear {
                viewModel.loadBooks()
            }
        }
    }
}

#Preview {
    BookSearchContentView()
}
