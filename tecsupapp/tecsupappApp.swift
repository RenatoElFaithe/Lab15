//
//  tecsupappApp.swift
//  tecsupapp
//
//  Created by Alumno Tecsup on 6/11/25.
//

import SwiftUI
import FirebaseCore // <--- 1. Importamos la librería de Firebase

// 2. Creamos el "Delegado" para configurar Firebase al inicio
class AppDelegate: NSObject, UIApplicationDelegate {
  func application(_ application: UIApplication,
                   didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
    
    FirebaseApp.configure() // <--- ¡Aquí arranca el motor!
    print("✅ Firebase configurado exitosamente")
    
    return true
  }
}

@main
struct tecsupappApp: App {
    // 3. Conectamos el delegado a la App
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    
    var body: some Scene {
        WindowGroup {
            LoginView()
        }
    }
}
