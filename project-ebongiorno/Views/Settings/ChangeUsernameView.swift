//
//  ChangeUsernameView.swift
//  project-ebongiorno
//
//  Created by Brian Hlonggul on 6/23/26.
//
//  Account sub-page for changing just the username, with a uniqueness check.
//

import SwiftUI

struct ChangeUsernameView: View {
    @EnvironmentObject var store: GamefolioStore
    @ObservedObject var user: User
    @Environment(\.dismiss) private var dismiss

    @State private var username: String

    init(user: User) {
        self.user = user
        _username = State(initialValue: user.username)
    }

    private var trimmed: String {
        username.trimmingCharacters(in: .whitespaces)
    }

    // Another account already using this username (case-insensitive).
    private var isTaken: Bool {
        store.users.contains {
            $0 !== user && $0.username.lowercased() == trimmed.lowercased()
        }
    }

    private var canSave: Bool {
        !trimmed.isEmpty && !isTaken && trimmed != user.username
    }

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(alignment: .leading, spacing: 12) {
                Text("Username")
                    .font(.custom("Jersey25-Regular", size: 18))
                    .foregroundColor(.gray)

                HStack(spacing: 4) {
                    Text("@")
                        .modifier(fontMod(size: 20))
                    TextField("", text: $username)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .foregroundStyle(.white)
                }
                .padding()
                .background(Color.gray.opacity(0.2))
                .cornerRadius(8)

                if isTaken {
                    Text("That username is already taken.")
                        .font(.custom("Jersey25-Regular", size: 14))
                        .foregroundColor(.red)
                }

                Spacer()
            }
            .padding()
        }
        .navigationTitle("Change Username")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(.black, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbarColorScheme(.dark, for: .navigationBar)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Save") {
                    user.username = trimmed
                    // ProfileView observes the store, not this User, so poke the
                    // store's publisher so the @username refreshes after saving.
                    store.currentUser = user
                    dismiss()
                }
                .foregroundColor(.white)
                .disabled(!canSave)
            }
        }
    }
}

#Preview {
    let store = GamefolioStore()
    store.currentUser = store.users.first
    return NavigationStack { ChangeUsernameView(user: store.users.first!) }
        .environmentObject(store)
}
