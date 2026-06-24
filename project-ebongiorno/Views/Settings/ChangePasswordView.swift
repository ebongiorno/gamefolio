//
//  ChangePasswordView.swift
//  project-ebongiorno
//
//  Created by Brian Hlonggul on 6/23/26.
//
//  Account sub-page for changing the password, validated against the current one.
//

import SwiftUI

struct ChangePasswordView: View {
    @ObservedObject var user: User
    @Environment(\.dismiss) private var dismiss

    @State private var current = ""
    @State private var newPassword = ""
    @State private var confirm = ""

    private var currentIsValid: Bool { user.checkPassword(current) }
    private var confirmMatches: Bool { newPassword == confirm }

    private var canSave: Bool {
        currentIsValid &&
        !newPassword.isEmpty &&
        confirmMatches &&
        newPassword != current
    }

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(alignment: .leading, spacing: 16) {
                secureField("Current Password", text: $current)
                if !current.isEmpty && !currentIsValid {
                    errorText("Current password is incorrect.")
                }

                secureField("New Password", text: $newPassword)
                secureField("Confirm New Password", text: $confirm)
                if !confirm.isEmpty && !confirmMatches {
                    errorText("Passwords don't match.")
                }

                Spacer()
            }
            .padding()
        }
        .navigationTitle("Change Password")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(.black, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbarColorScheme(.dark, for: .navigationBar)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Save") {
                    user.updatePassword(newPassword)
                    dismiss()
                }
                .foregroundColor(.white)
                .disabled(!canSave)
            }
        }
    }

    private func secureField(_ label: String, text: Binding<String>) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(label)
                .font(.custom("Jersey25-Regular", size: 18))
                .foregroundColor(.gray)
            SecureField("", text: text)
                .padding()
                .background(Color.gray.opacity(0.2))
                .cornerRadius(8)
                .foregroundStyle(.white)
        }
    }

    private func errorText(_ message: String) -> some View {
        Text(message)
            .font(.custom("Jersey25-Regular", size: 14))
            .foregroundColor(.red)
    }
}

#Preview {
    NavigationStack {
        ChangePasswordView(user: User(name: "Test", username: "test", password: "123"))
    }
}
