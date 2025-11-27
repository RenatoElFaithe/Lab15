//
//  LoginView.swift
//  tecsupapp
//
//  Created by Alumno Tecsup on 6/11/25.
//

import SwiftUI

// Estilo del botón (lo dejamos igual porque estaba bonito)
struct RoundButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color.blue)
            .foregroundColor(Color.white)
            .cornerRadius(12)
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
            .padding(.horizontal)
    }
}

struct LoginView: View {
    
    // Conectamos con el ViewModel (el cerebro)
    @StateObject private var viewModel = LoginViewModel()
    // Variable para controlar la navegación
    @State private var goToBook = false
    
    var body: some View {
        NavigationStack {
            VStack { // <--- 1. AQUÍ EMPIEZA EL VSTACK
                
                Image(systemName: "person.circle.fill")
                    .resizable()
                    .frame(width: 80, height: 80)
                    .padding(.bottom, 10)
                
                Text("Iniciar Sesión")
                    .font(.largeTitle)
                    .padding()
                
                // Campo Correo
                TextField("Correo", text: $viewModel.email)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never) // Importante: Sin mayúsculas
                    .padding()
                
                // Campo Contraseña
                SecureField("Contraseña", text: $viewModel.password)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .textInputAutocapitalization(.never)
                    .padding()
                
                // Lógica del botón o cargador
                if viewModel.isLoading {
                    ProgressView() // La ruedita girando
                        .padding()
                } else {
                    Button("Ingresar") {
                        viewModel.login()
                    }
                    .buttonStyle(RoundButtonStyle())
                    .padding()
                }
                
                // Enlace al registro -> ¡CAMBIO AQUÍ! Ahora apunta a RegisterView
                NavigationLink(destination: RegisterView()) {
                    Text("¿No tienes cuenta? Regístrate")
                        .foregroundColor(.blue)
                        .padding(.top, 10)
                }
                
            } // <--- 2. ¡AQUÍ TERMINA EL VSTACK!
            .padding() // Este padding es para el VStack
            
            // --- MODIFICADORES (Pegados al NavigationStack) ---
            
            // A. Navegación automática
            .navigationDestination(isPresented: $goToBook) {
                BookListView()
            }
            
            // B. Alerta de errores (Usuario/Contra incorrectos)
            .alert(isPresented: $viewModel.showAlert) {
                Alert(title: Text("Error"),
                      message: Text(viewModel.errorMessage),
                      dismissButton: .default(Text("Aceptar")))
            }
            
        } // <--- 3. AQUÍ TERMINA EL NAVIGATIONSTACK
        
        // C. Escuchamos si el login fue exitoso (usando la sintaxis moderna de iOS 17+)
        .onChange(of: viewModel.isAuthenticated) { oldValue, isAuthenticated in
            if isAuthenticated {
                goToBook = true
            }
        }
    }
}

#Preview {
    LoginView()
}
