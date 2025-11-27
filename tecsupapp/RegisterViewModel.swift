//
//  RegisterViewModel.swift
//  tecsupapp
//
//  ViewModel para manejar el registro de usuario en Auth y Firestore
//

import Foundation
import FirebaseAuth
import FirebaseFirestore // Importación de la base de datos

class RegisterViewModel: ObservableObject {
    
    // 1. Datos del formulario
    @Published var firstName = ""
    @Published var lastName = ""
    @Published var dni = ""
    @Published var birthDate = Date()
    @Published var email = ""
    @Published var password = ""
    
    // 2. Estados de la UI
    @Published var isAuthenticated = false // Para la navegación
    @Published var isLoading = false // Para el indicador de carga
    @Published var showAlert = false // Para la alerta de error
    @Published var errorMessage = ""
    
    // Instancia de Firestore
    private let db = Firestore.firestore()
    
    // Función principal de registro
    func register() {
        // Validación de campos
        guard !firstName.isEmpty, !lastName.isEmpty, !email.isEmpty, !password.isEmpty else {
            self.errorMessage = "Debes llenar todos los campos."
            self.showAlert = true
            return
        }
        
        // Validación de contraseña
        guard password.count >= 6 else {
            self.errorMessage = "La contraseña debe tener al menos 6 caracteres."
            self.showAlert = true
            return
        }
        
        self.isLoading = true
        
        // --- 1. REGISTRO EN FIREBASE AUTH ---
        Auth.auth().createUser(withEmail: email, password: password) { [weak self] authResult, error in
            guard let self = self else { return }
            
            if let error = error {
                // Error en Auth (ej: correo ya en uso)
                self.isLoading = false
                self.errorMessage = "Error de registro: \(error.localizedDescription)"
                self.showAlert = true
                return
            }
            
            // 2. Éxito en Auth: obtenemos el UserID
            guard let uid = authResult?.user.uid else {
                self.isLoading = false
                self.errorMessage = "Error interno: No se pudo obtener el User ID."
                self.showAlert = true
                return
            }
            
            // --- 2. GUARDAR DATOS ADICIONALES EN FIRESTORE ---
            self.saveUserDataToFirestore(uid: uid)
        }
    }
    
    // Función para guardar datos extra del usuario en Firestore
    private func saveUserDataToFirestore(uid: String) {
        let userData: [String: Any] = [
            "uid": uid,
            "firstName": self.firstName,
            "lastName": self.lastName,
            "dni": self.dni,
            "birthDate": self.birthDate,
            "email": self.email,
            "registrationDate": Timestamp(date: Date())
        ]
        
        // La colección se llama 'users', y el documento tiene el mismo ID que el UserID de Auth
        self.db.collection("users").document(uid).setData(userData) { [weak self] error in
            guard let self = self else { return }
            
            self.isLoading = false
            
            if let error = error {
                // Error al guardar en Firestore
                self.errorMessage = "Error al guardar datos: \(error.localizedDescription)"
                self.showAlert = true
            } else {
                // ÉXITO: Usuario creado en Auth y datos guardados en Firestore
                print("✅ Usuario y datos de Firestore creados con éxito. UID: \(uid)")
                self.isAuthenticated = true // Dispara la navegación
            }
        }
    }
}
