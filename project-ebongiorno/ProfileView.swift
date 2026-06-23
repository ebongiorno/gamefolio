//
//  ProfileView.swift
//  project-ebongiorno
//
//  Created by Brian Hlonggul on 6/23/26.
//
//  Shows the current user's account info and stats, plus a log out button.
//

import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var store: GamefolioStore
    @State private var showingLogin = false

    private let navy = Color(red: 0.02, green: 0.09, blue: 0.33)

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            if let user = store.currentUser {
                VStack(spacing: 24) {
                    // Header
                    VStack(spacing: 4) {
                        Image(systemName: "person.crop.circle.fill")
                            .font(.system(size: 70))
                            .foregroundColor(.white)

                        Text(user.name)
                            .modifier(fontMod(size: 35))

                        Text("@\(user.username)")
                            .font(.custom("Jersey25-Regular", size: 20))
                            .foregroundColor(.gray)
                    }
                    .padding(.top, 40)

                    if store.isLoggedIn {
                        // Stats
                        HStack(spacing: 16) {
                            statCard(value: user.playlists.count, label: "Playlists")
                            statCard(value: user.gamesPlayed, label: "Games")
                            statCard(value: user.friends.count, label: "Friends")
                        }
                        .padding(.horizontal)

                        Spacer()

                        // Log out
                        Button {
                            store.logout()
                        } label: {
                            Text("Log Out")
                                .modifier(fontMod(size: 22))
                                .padding(.horizontal, 25)
                                .padding(.vertical, 10)
                                .background(Capsule().fill(navy))
                        }
                        .foregroundColor(.white)
                        .padding(.bottom, 40)
                    } else {
                        // Guest: invite to log in
                        Text("You're browsing as a guest.")
                            .font(.custom("Jersey25-Regular", size: 18))
                            .foregroundColor(.gray)

                        Spacer()

                        Button {
                            showingLogin = true
                        } label: {
                            Text("Log In")
                                .modifier(fontMod(size: 22))
                                .padding(.horizontal, 25)
                                .padding(.vertical, 10)
                                .background(Capsule().fill(navy))
                        }
                        .foregroundColor(.white)
                        .padding(.bottom, 40)
                    }
                }
            }
        }
        .sheet(isPresented: $showingLogin) {
            ZStack(alignment: .topTrailing) {
                LoginView()
                    .environmentObject(store)

                // Explicit way back out of the login sheet.
                Button {
                    showingLogin = false
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .font(.system(size: 30))
                        .foregroundStyle(.white)
                }
                .padding()
            }
        }
    }

    private func statCard(value: Int, label: String) -> some View {
        VStack(spacing: 4) {
            Text("\(value)")
                .modifier(fontMod(size: 30))
            Text(label)
                .font(.custom("Jersey25-Regular", size: 16))
                .foregroundColor(.gray)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 16)
        .background(navy)
        .cornerRadius(12)
    }
}

#Preview {
    let store = GamefolioStore()
    store.currentUser = store.users.first
    return ProfileView()
        .environmentObject(store)
}
