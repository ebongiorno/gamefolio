//
//  SignUpView.swift
//  project-ebongiorno
//
//  Created by Emily Bongiorno on 6/22/26.
//

import SwiftUI

struct SignUpView: View {
    @EnvironmentObject var store: GamefolioStore
    @Environment(\.dismiss) var dismiss

    @State private var username = ""
    @State private var name = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    @State private var error = ""

    var body: some View {
        ZStack {
            Theme.background
                .ignoresSafeArea()
            
            VStack(spacing: 20) {
                // Header
                Text("Create Account")
                        .font(.custom("Jersey25-Regular", size: 40))
                        .foregroundStyle(Color.primary)

                Divider()
                    .overlay(Color.gray.opacity(0.4))

                // Username
                VStack(alignment: .leading) {
                    Text("Username")
                        .font(.custom("Jersey25-Regular", size: 20))
                        .foregroundStyle(Color.primary)

                    TextField("", text: $username)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .foregroundStyle(Color.primary)
                        .background(
                            RoundedRectangle(cornerRadius: 15)
                                .fill(Color.gray.opacity(0.2))
                        )
                }

                // Name
                VStack(alignment: .leading) {
                    Text("Name")
                        .font(.custom("Jersey25-Regular", size: 20))
                        .foregroundStyle(Color.primary)

                    TextField("", text: $name)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .foregroundStyle(Color.primary)
                        .background(
                            RoundedRectangle(cornerRadius: 15)
                                .fill(Color.gray.opacity(0.2))
                        )
                }

                // Password
                VStack(alignment: .leading) {
                    Text("Password")
                        .font(.custom("Jersey25-Regular", size: 20))
                        .foregroundStyle(Color.primary)

                    SecureField("", text: $password)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .foregroundStyle(Color.primary)
                        .background(
                            RoundedRectangle(cornerRadius: 15)
                                .fill(Color.gray.opacity(0.2))
                        )
                }

                // Confirm Password
                VStack(alignment: .leading) {
                    Text("Confirm Password")
                        .font(.custom("Jersey25-Regular", size: 20))
                        .foregroundStyle(Color.primary)

                    SecureField("", text: $confirmPassword)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .foregroundStyle(Color.primary)
                        .background(
                            RoundedRectangle(cornerRadius: 15)
                                .fill(Color.gray.opacity(0.2))
                        )
                }

                if !error.isEmpty {
                    Text(error)
                        .font(.custom("Jersey25-Regular", size: 16))
                        .foregroundStyle(.red)
                }

                Button {
                    createAccount()
                } label: {
                    Text("Sign Up")
                        .font(.custom("Jersey25-Regular", size: 22))
                        .padding(.horizontal, 25)
                        .padding(.vertical, 10)
                        .background(
                            Capsule()
                                .fill(Color(red: 0.02, green: 0.09, blue: 0.33))
                        )
                }
                .foregroundStyle(.white)   // on navy accent

                Spacer()
            }
            .padding()
        }
    }

    func createAccount() {
        let trimmedUsername = username.trimmingCharacters(in: .whitespaces)
        let trimmedName = name.trimmingCharacters(in: .whitespaces)

        guard !trimmedUsername.isEmpty, !password.isEmpty else {
            error = "Please enter a username and password."
            return
        }
        guard password == confirmPassword else {
            error = "Passwords don't match."
            return
        }

        let displayName = trimmedName.isEmpty ? trimmedUsername : trimmedName
        if !store.register(name: displayName, username: trimmedUsername, password: password) {
            error = "That username is already taken."
        }
        // On success the new account becomes current; LoginView's .onChange
        // dismisses the whole sheet (and register() carries over guest data).
    }
}

#Preview {
    SignUpView()
        .environmentObject(GamefolioStore())
}
