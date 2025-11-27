//
//  RegisterView.swift
//  tecsupapp
//
//  Vista del formulario de registro completo
//

import SwiftUI

struct RegisterView: View {
    
    @StateObject private var viewModel = RegisterViewModel()
    @State private var goToBook = false
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                
                Text("Crea tu cuenta Tecsup")
                    .font(.largeTitle)
                    .bold()
                    .padding(.top, 20)
                
                Text("Información Personal")
                    .font(.headline)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.top)
                
                // --- CAMPOS DE DATOS ---
                Group {
                    TextField("Nombres", text: $viewModel.firstName)
                    TextField("Apellidos", text: $viewModel.lastName)
                    TextField("DNI", text: $viewModel.dni)
                        .keyboardType(.numberPad)
                    
                    // Selector de Fecha de Nacimiento
                    DatePicker("Fecha de Nacimiento", selection: $viewModel.birthDate, displayedComponents: .date)
                        .padding(.vertical, 8)
                }
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .textInputAutocapitalization(.words)
                
                
                Text("Credenciales")
                    .font(.headline)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.top)
                
                // Campo Correo
                TextField("Correo Electrónico", text: $viewModel.email)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
                
                // Campo Contraseña
                SecureField("Contraseña (mínimo 6 caracteres)", text: $viewModel.password)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .textInputAutocapitalization(.never)
                
                // --- BOTÓN DE REGISTRO ---
                if viewModel.isLoading {
                    ProgressView("Registrando...")
                        .padding(.vertical, 10)
                } else {
                    Button("Registrarme") {
                        viewModel.register()
                    }
                    // Utilizamos el estilo de botón que ya tienes definido en LoginView
                    .buttonStyle(RoundButtonStyle())
                    .padding(.top, 10)
                }
                
            }
            .padding(.horizontal)
            
            // Navegación automática si el registro fue exitoso
            .navigationDestination(isPresented: $goToBook) {
                BookListView()
            }
            
            // Alerta de errores
            .alert(isPresented: $viewModel.showAlert) {
                Alert(title: Text("Error de Registro"),
                      message: Text(viewModel.errorMessage),
                      dismissButton: .default(Text("Aceptar")))
            }
            
        } // Cierre ScrollView
        .navigationTitle("Registro de Nuevo Usuario")
        // Escuchamos si el registro fue exitoso (isAuthenticated = true)
        .onChange(of: viewModel.isAuthenticated) { oldValue, isAuthenticated in
            if isAuthenticated {
                // Una vez autenticado, activamos la navegación
                goToBook = true
            }
        }
    }
}

#Preview {
    RegisterView()
}
