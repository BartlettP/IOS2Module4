//
//  IOS2Module4App.swift
//  IOS2Module4
//
//  Created by Bartlett Powell on 4/19/26.
//
import SwiftUI
import FirebaseCore
 
@main
struct IOS2Module4App: App {
    
    init() {
        FirebaseApp.configure()
        print("Firebase configured successfully")
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(AuthViewModel())
        }
    }
}
 
