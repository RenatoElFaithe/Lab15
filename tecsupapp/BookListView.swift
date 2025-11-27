//
//  BookListView.swift
//  tecsupapp
//
//  Vista para mostrar la lista de libros con búsqueda y tiempo real.
//

import SwiftUI

struct BookListView: View {
    
    // Conectamos el ViewModel que tiene la lógica de Firestore y la búsqueda
    @StateObject var viewModel = BookListViewModel()
    
    var body: some View {
        NavigationStack {
            
            // Lógica para mostrar la lista o el progreso
            if viewModel.isLoading && viewModel.books.isEmpty {
                ProgressView("Cargando libros...")
            } else if viewModel.filteredBooks.isEmpty && !viewModel.searchText.isEmpty {
                // Si la lista filtrada está vacía pero hay texto de búsqueda
                ContentUnavailableView.search(text: viewModel.searchText)
            }
            else {
                // Lista que usa los libros FILTRADOS (propiedad computada en el ViewModel)
                List(viewModel.filteredBooks) { book in
                    BookRowView(book: book) // Usamos la vista de fila que definimos abajo
                }
                .navigationTitle("Catálogo de Libros")
            }
        }
        // Agregamos el modificador de búsqueda, conectado a viewModel.searchText
        .searchable(text: $viewModel.searchText, prompt: "Buscar por título o autor")
        .refreshable {
            // Permite recargar la lista manualmente (aunque es en tiempo real)
            viewModel.fetchBooksInRealTime()
        }
    }
}

// --- VISTA DE FILA BÁSICA PARA MOSTRAR LOS DATOS ---
struct BookRowView: View {
    let book: Book
    
    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            HStack {
                // Ícono de libro como placeholder
                Image(systemName: "book.fill")
                    .resizable()
                    .frame(width: 40, height: 40)
                    .foregroundColor(.blue)
                
                VStack(alignment: .leading) {
                    Text(book.title)
                        .font(.headline)
                    Text("Autor: \(book.author)")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
            }
            Divider()
            HStack {
                Text("Precio: S/\(String(format: "%.2f", book.price))")
                    .font(.caption)
                    .bold()
                Spacer()
                // Muestra el stock, que se actualizará en tiempo real
                Text("Stock: \(book.stock)")
                    .font(.caption)
                    .foregroundColor(book.stock > 0 ? .green : .red)
            }
        }
        .padding(.vertical, 5)
    }
}

#Preview {
    BookListView()
}
