//
//  LoginViewModel.swift
//  tecsupapp
//
//  Created by Alumno Tecsup on 6/11/25.
//

import Foundation
import FirebaseAuth // <--- ESTO ES VITAL: Importar Firebase Auth

class LoginViewModel: ObservableObject {
    
    // Variables para los campos de texto
    @Published var email = ""
    @Published var password = ""
    
    // Variables de estado (controlan qué se muestra en pantalla)
    @Published var isAuthenticated = false
    @Published var showAlert = false
    @Published var errorMessage = "" // Para mostrar el error exacto de Firebase
    @Published var isLoading = false // Para mostrar la ruedita de carga
    
    func login() {
        // 1. Validamos que no envíen campos vacíos
        guard !email.isEmpty, !password.isEmpty else {
            self.errorMessage = "Ingresa tu correo y contraseña."
            self.showAlert = true
            return
        }
        
        // 2. Activamos el modo "Cargando" (bloquea el botón y muestra spinner)
        self.isLoading = true
        
        // 3. Llamamos a Firebase para iniciar sesión
        Auth.auth().signIn(withEmail: email, password: password) { [weak self] authResult, error in
            guard let self = self else { return }
            
            // 4. Firebase respondió, desactivamos "Cargando"
            self.isLoading = false
            
            if let error = error {
                // CASO ERROR: Contraseña mal, usuario no existe, sin internet...
                print("Error en login: \(error.localizedDescription)")
                self.errorMessage = "Error: Verifica tu correo o contraseña."
                self.showAlert = true
            } else {
                // CASO ÉXITO: El usuario existe y la contraseña es correcta
                print("✅ Usuario logueado: \(authResult?.user.uid ?? "ID desconocido")")
                self.isAuthenticated = true
            }
        }
    }
}
