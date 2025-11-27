//
//  BookListViewModel.swift
//  tecsupapp
//
//  ViewModel para cargar y buscar libros de Firestore en tiempo real.
//

import Foundation
import FirebaseFirestore
import FirebaseAuth

class BookListViewModel: ObservableObject {
    
    @Published var books = [Book]() // Lista de libros cargados de Firestore
    @Published var searchText = ""  // Texto ingresado por el usuario para buscar
    @Published var isLoading = false
    
    private var db = Firestore.firestore()
    private var listener: ListenerRegistration? // Para el oyente en tiempo real
    
    // Propiedad computada para filtrar la lista según el texto de búsqueda
    var filteredBooks: [Book] {
        if searchText.isEmpty {
            return books // Muestra todos los libros si no hay búsqueda
        } else {
            return books.filter { book in
                // Filtra por título o autor (ignorando mayúsculas/minúsculas)
                return book.title.localizedCaseInsensitiveContains(searchText) ||
                       book.author.localizedCaseInsensitiveContains(searchText)
            }
        }
    }
    
    init() {
        fetchBooksInRealTime()
    }
    
    // Función para iniciar la escucha en tiempo real
    func fetchBooksInRealTime() {
        self.isLoading = true
        
        // 1. Apuntamos a la colección 'books'
        // Ordenamos por título
        listener = db.collection("books")
            .order(by: "title")
            .addSnapshotListener { [weak self] (querySnapshot, error) in
                guard let self = self else { return }
                
                self.isLoading = false
                
                if let error = error {
                    print("Error al escuchar cambios en Firestore: \(error.localizedDescription)")
                    return
                }
                
                guard let documents = querySnapshot?.documents else {
                    print("No hay documentos en la colección 'books'")
                    self.books = []
                    return
                }
                
                // 2. Mapeamos los documentos a nuestro modelo 'Book' (¡Ajuste clave aquí!)
                self.books = documents.compactMap { doc -> Book? in
                    // Intentamos decodificar los campos de Firestore
                    let data = doc.data()
                    
                    guard
                        let title = data["title"] as? String,
                        let author = data["author"] as? String,
                        let category = data["category"] as? String,
                        let price = data["price"] as? Double,
                        let stock = data["stock"] as? Int
                    else {
                        print("Advertencia: Documento de libro incompleto o con tipo de dato incorrecto: \(doc.documentID)")
                        return nil // Ignoramos documentos incompletos
                    }
                    
                    // Creamos el objeto Book asignando manualmente el ID del documento
                    return Book(
                        id: doc.documentID, // Asignamos el ID del documento de Firestore
                        title: title,
                        author: author,
                        category: category,
                        price: price,
                        imageUrl: data["imageUrl"] as? String, // imageUrl es opcional
                        stock: stock
                    )
                }
                
                print("✅ Libros actualizados en tiempo real: \(self.books.count)")
            }
    }
    
    // Es buena práctica remover el oyente cuando el ViewModel se destruye
    deinit {
        listener?.remove()
    }
}
