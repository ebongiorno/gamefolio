//
//  SignUpView.swift
//  project-ebongiorno
//
//  Created by Emily Bongiorno on 6/22/26.
//

import SwiftUI

struct SignUpView: View {

    @State private var username = ""
    @State private var email = ""
    @State private var password = ""
    @State private var confirmPassword = ""

    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea()
            
            VStack(spacing: 20) {
                // Header
                Text("Create Account")
                        .font(.custom("Jersey25-Regular", size: 40))
                        .foregroundStyle(.white)

                Divider()
                    .overlay(.white.opacity(0.3))

                // Username
                VStack(alignment: .leading) {
                    Text("Username")
                        .font(.custom("Jersey25-Regular", size: 20))
                        .foregroundStyle(.white)

                    TextField("", text: $username)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .foregroundStyle(.white)
                        .background(
                            RoundedRectangle(cornerRadius: 15)
                                .fill(Color.white.opacity(0.1))
                        )
                }

                // Email
                VStack(alignment: .leading) {
                    Text("Email")
                        .font(.custom("Jersey25-Regular", size: 20))
                        .foregroundStyle(.white)

                    TextField("", text: $email)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .foregroundStyle(.white)
                        .background(
                            RoundedRectangle(cornerRadius: 15)
                                .fill(Color.white.opacity(0.1))
                        )
                }

                // Password
                VStack(alignment: .leading) {
                    Text("Password")
                        .font(.custom("Jersey25-Regular", size: 20))
                        .foregroundStyle(.white)

                    SecureField("", text: $password)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .foregroundStyle(.white)
                        .background(
                            RoundedRectangle(cornerRadius: 15)
                                .fill(Color.white.opacity(0.1))
                        )
                }

                // Confirm Password
                VStack(alignment: .leading) {
                    Text("Confirm Password")
                        .font(.custom("Jersey25-Regular", size: 20))
                        .foregroundStyle(.white)

                    SecureField("", text: $confirmPassword)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .foregroundStyle(.white)
                        .background(
                            RoundedRectangle(cornerRadius: 15)
                                .fill(Color.white.opacity(0.1))
                        )
                }

                Spacer()
            }
            .padding()
        }
    }

    func createAccount() {
        //logic here later
    }
}

#Preview {
    SignUpView()
}
