//
//  ContentView.swift
//  IOS2Module4
//
//  Created by Bartlett Powell on 4/19/26.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var auth: AuthViewModel
    
    var body: some View {
        if auth.isSignedIn {
            HomeView()
        } else {
            LoginView()
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(AuthViewModel())
}
