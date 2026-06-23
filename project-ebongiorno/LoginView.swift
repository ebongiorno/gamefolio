//
//  LoginView.swift
//  project-ebongiorno
//
//  Created by Emily Bongiorno on 6/22/26.
//

import SwiftUI

struct LoginView: View {
    @State private var email = ""
    @State private var password = ""
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black
                    .ignoresSafeArea()
                
                VStack(spacing: 25) {
                    
                    //Header
                    HStack {
                        ZStack {
                            Image(systemName: "bookmark.fill")
                                .font(.system(size: 28))
                                .foregroundColor(.white)
                            
                            Image(systemName: "bookmark.fill")
                                .font(.system(size: 24))
                                .foregroundColor(Color(red: 0.02, green: 0.09, blue: 0.33))
                        }
                        // Spacer()
                        Text("GameFolio")
                            .modifier(fontMod(size: 40))
                        //Spacer()
                        ZStack {
                            Image(systemName: "bookmark.fill")
                                .font(.system(size: 28))
                                .foregroundColor(.white)
                            
                            Image(systemName: "bookmark.fill")
                                .font(.system(size: 24))
                                .foregroundColor(Color(red: 0.02, green: 0.09, blue: 0.33))
                        }
                    }
                    .foregroundStyle(.white)
                    .padding(.horizontal)
                    
                    Divider()
                        .overlay(.white.opacity(0.3))
                    
                    //Login Title
                    Text("Log In")
                        .font(.custom("Jersey25-Regular", size: 30))
                        .foregroundStyle(.white)
                    
                    //Email
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Email")
                            .modifier(fontMod(size: 20))
                        
                        TextField("", text: $email)
                            .padding()
                            .background(Color(.systemGray6).opacity(0.15))
                            .foregroundStyle(.white)
                    }
                    
                    //Password
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Password")
                            .modifier(fontMod(size: 20))
                        
                        SecureField("", text: $password)
                            .padding()
                            .background(Color(.systemGray6).opacity(0.15))
                            .foregroundStyle(.white)
                    }
                    
                    //Links
                    Button("Forgot Password?") {
                        // action
                    }
                    .modifier(fontMod(size: 20))
                    
                    //NavigationStack {
                    NavigationLink(destination: SignUpView()) {
                        Text("Don't have an account? Sign Up")
                            .modifier(fontMod(size: 20))
                    }
                    .modifier(fontMod(size: 20))
                    
                    //Login Button
                    Button {
                        // login logic
                        if !email.isEmpty && !password.isEmpty {
                            //check from json
                            //if in, change to account view and read playlists
                        }
                    } label: {
                        Text("Log In")
                            .font(.custom("Jersey25-Regular", size: 22))
                            .padding(.horizontal, 25)
                            .padding(.vertical, 10)
                            .background(
                                Capsule()
                                    .fill(Color(red: 0.02, green: 0.09, blue: 0.33))
                            )
                    }
                    .foregroundStyle(.white)
                    
                    Spacer()
                }
                .padding()
            }
        }
        .overlay(alignment: .topTrailing) {
            // Way back out when shown as a sheet.
            Button {
                dismiss()
            } label: {
                Image(systemName: "xmark.circle.fill")
                    .font(.system(size: 30))
                    .foregroundStyle(.white)
            }
            .padding()
        }
    }
}

#Preview {
    LoginView()
}
