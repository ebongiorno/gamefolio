//
//  AccountSettingsView.swift
//  project-ebongiorno
//
//  Created by Brian Hlonggul on 6/23/26.
//
//  Account sub-page of Settings: shows account info and an Edit Profile entry.
//

import SwiftUI

struct AccountSettingsView: View {
    @EnvironmentObject var store: GamefolioStore

    var body: some View {
        List {
            if let user = store.currentUser {
                Section {
                    HStack(spacing: 12) {
                        AvatarView(data: user.avatarData, size: 44)
                        VStack(alignment: .leading, spacing: 2) {
                            Text(user.name)
                                .modifier(fontMod(size: 22))
                            Text("@\(user.username)")
                                .font(.custom("Jersey25-Regular", size: 14))
                                .foregroundColor(.gray)
                        }
                    }
                    .padding(.vertical, 4)
                }
                .listRowBackground(Color.gray.opacity(0.2))

                if store.isLoggedIn {
                    Section {
                        NavigationLink {
                            ChangeUsernameView(user: user)
                        } label: {
                            HStack {
                                Text("Username")
                                    .font(.custom("Jersey25-Regular", size: 18))
                                    .foregroundColor(.white)
                                Spacer()
                                Text("@\(user.username)")
                                    .font(.custom("Jersey25-Regular", size: 16))
                                    .foregroundColor(.gray)
                            }
                        }

                        NavigationLink {
                            EditProfileView(user: user)
                        } label: {
                            Text("Edit Profile")
                                .font(.custom("Jersey25-Regular", size: 18))
                                .foregroundColor(.white)
                        }

                        NavigationLink {
                            ChangePasswordView(user: user)
                        } label: {
                            Text("Change Password")
                                .font(.custom("Jersey25-Regular", size: 18))
                                .foregroundColor(.white)
                        }
                    }
                    .listRowBackground(Color.gray.opacity(0.2))
                }
            }
        }
        .scrollContentBackground(.hidden)
        .background(Color.black.ignoresSafeArea())
        .navigationTitle("Account")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(.black, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbarColorScheme(.dark, for: .navigationBar)
    }
}

#Preview {
    let store = GamefolioStore()
    store.currentUser = store.users.first
    return NavigationStack { AccountSettingsView() }
        .environmentObject(store)
}
