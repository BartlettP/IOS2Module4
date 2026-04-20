//
//  HomeView.swift
//  IOS2Module4
//
//  Created by Bartlett Powell on 4/19/26.
//

import SwiftUI
import FirebaseAuth

struct HomeView: View {
    @EnvironmentObject var auth: AuthViewModel
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Spacer()
                
                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 60))
                    .foregroundStyle(.green)
                
                Text("You're signed in!")
                    .font(.title)
                    .bold()
                
                if let email = auth.user?.email {
                    Text(email)
                        .font(.subheadline)
                        .foregroundStyle(.gray)
                }
                
                Spacer()
                
                Button(action: {
                    auth.signOut()
                }) {
                    Text("Sign Out")
                        .font(.headline)
                        .frame(maxWidth: .infinity, minHeight: 44)
                }
                .background(Color.red)
                .foregroundStyle(.white)
                .clipShape(RoundedRectangle(cornerRadius: 10))
                .padding(.horizontal)
                .padding(.bottom, 40)
            }
            .navigationTitle("Home")
        }
    }
}

#Preview {
    HomeView()
        .environmentObject(AuthViewModel())
}
