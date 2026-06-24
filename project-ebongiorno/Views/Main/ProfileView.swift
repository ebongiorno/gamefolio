//
//  ProfileView.swift
//  project-ebongiorno
//
//  Created by Brian Hlonggul on 6/23/26.
//
//  Shows the current user's account info, stats, and their playlists/friends.
//

import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var store: GamefolioStore
    @State private var showingLogin = false
    @State private var showingEditProfile = false
    @State private var section: ProfileSection = .playlists

    private let navy = Color(red: 0.02, green: 0.09, blue: 0.33)

    // Which list shows under the stat cards.
    private enum ProfileSection: String, CaseIterable, Identifiable {
        case playlists = "Playlists", friends = "Friends"
        var id: String { rawValue }
    }

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            if let user = store.currentUser {
                if store.isLoggedIn {
                    loggedInProfile(user)
                } else {
                    guestProfile(user)
                }
            }
        }
        .sheet(isPresented: $showingLogin) {
            LoginView()
                .environmentObject(store)
        }
    }

    // MARK: - Logged in

    private func loggedInProfile(_ user: User) -> some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                // Settings
                HStack {
                    Spacer()
                    Button {
                        // settings (coming soon)
                    } label: {
                        Image(systemName: "gearshape.fill")
                            .font(.system(size: 22))
                            .foregroundColor(.white)
                    }
                }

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

                // Bio
                if !user.bio.isEmpty {
                    Text(user.bio)
                        .font(.custom("Jersey25-Regular", size: 18))
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }

                // Share / Edit
                HStack(spacing: 12) {
                    ShareLink(item: profileShareText(user)) {
                        Text("Share Profile")
                            .font(.custom("Jersey25-Regular", size: 18))
                            .padding(.horizontal, 18)
                            .padding(.vertical, 8)
                            .background(Capsule().fill(navy))
                    }
                    .foregroundColor(.white)

                    actionButton("Edit Profile") { showingEditProfile = true }
                }

                // Stats
                HStack(spacing: 16) {
                    statCard(value: user.playlistsCreated, label: "Playlists")
                    statCard(value: user.gamesPlayed, label: "Games")
                    statCard(value: user.friends.count, label: "Friends")
                }

                // Favorite game
                if let favorite = favoriteGame(user) {
                    favoriteGameCard(favorite)
                }

                // Section switcher
                HStack(spacing: 28) {
                    ForEach(ProfileSection.allCases) { tab in
                        Button {
                            section = tab
                        } label: {
                            Text(tab.rawValue)
                                .font(.custom("Jersey25-Regular", size: 20))
                                .foregroundColor(section == tab ? .white : .gray)
                        }
                    }
                    Spacer()
                }
                .padding(.top, 4)

                // Section content
                switch section {
                case .playlists: playlistList(user)
                case .friends:   friendList(user)
                }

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
                .padding(.top, 8)
                .padding(.bottom, 40)
                }
                .padding()
            }
            .background(Color.black)
        }
        .sheet(isPresented: $showingEditProfile) {
            EditProfileView(user: user)
                .environmentObject(store)
        }
    }

    // MARK: - Sections

    private func playlistList(_ user: User) -> some View {
        VStack(spacing: 12) {
            if user.playlists.isEmpty {
                emptyText("No playlists yet.")
            } else {
                ForEach(user.playlists) { playlist in
                    HStack(spacing: 12) {
                        NavigationLink(destination: PlaylistDetailView(playlist: playlist)) {
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(playlist.title)
                                        .modifier(fontMod(size: 20))
                                    Text("\(playlist.games.count) games")
                                        .font(.custom("Jersey25-Regular", size: 14))
                                        .foregroundColor(.gray)
                                }
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .foregroundColor(.gray)
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .contentShape(Rectangle())
                        }
                        .buttonStyle(.plain)

                        ShareLink(item: playlistShareText(playlist)) {
                            Image(systemName: "square.and.arrow.up")
                                .foregroundColor(.white)
                        }
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.gray.opacity(0.2))
                    .cornerRadius(12)
                }
            }
        }
    }

    private func friendList(_ user: User) -> some View {
        VStack(spacing: 12) {
            if user.friends.isEmpty {
                emptyText("No friends yet.")
            } else {
                ForEach(user.friends) { friend in
                    HStack(spacing: 12) {
                        Image(systemName: "person.crop.circle.fill")
                            .font(.system(size: 36))
                            .foregroundColor(.white)
                        VStack(alignment: .leading, spacing: 2) {
                            Text(friend.name)
                                .modifier(fontMod(size: 20))
                            Text("@\(friend.username)")
                                .font(.custom("Jersey25-Regular", size: 14))
                                .foregroundColor(.gray)
                        }
                        Spacer()
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.gray.opacity(0.2))
                    .cornerRadius(12)
                }
            }
        }
    }

    // Highest-rated game in the library (tie-break by hours played).
    private func favoriteGame(_ user: User) -> Game? {
        user.library.max { a, b in
            a.rating != b.rating ? a.rating < b.rating : a.hours < b.hours
        }
    }

    private func favoriteGameCard(_ game: Game) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Favorite Game")
                .font(.custom("Jersey25-Regular", size: 16))
                .foregroundColor(.gray)

            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(game.title)
                        .modifier(fontMod(size: 22))
                    Text("by \(game.dev)")
                        .font(.custom("Jersey25-Regular", size: 14))
                        .foregroundColor(.gray)
                    Text(game.genre.rawValue)
                        .font(.custom("Jersey25-Regular", size: 14))
                        .foregroundColor(.gray)
                }
                Spacer()
                HStack(spacing: 2) {
                    ForEach(0..<game.rating, id: \.self) { _ in
                        Image(systemName: "star.fill")
                            .foregroundColor(.yellow)
                            .font(.caption)
                    }
                }
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(navy)
        .cornerRadius(12)
    }

    // MARK: - Guest

    private func guestProfile(_ user: User) -> some View {
        VStack(spacing: 24) {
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

    // MARK: - Reusable pieces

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

    private func actionButton(_ title: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(.custom("Jersey25-Regular", size: 18))
                .padding(.horizontal, 18)
                .padding(.vertical, 8)
                .background(Capsule().fill(navy))
        }
        .foregroundColor(.white)
    }

    private func profileShareText(_ user: User) -> String {
        var text = "Check out \(user.name) (@\(user.username)) on GameFolio!"
        if !user.bio.isEmpty { text += " \(user.bio)" }
        text += " \(user.playlistsCreated) playlists · \(user.gamesPlayed) games."
        return text
    }

    private func playlistShareText(_ playlist: Playlist) -> String {
        "Check out my \"\(playlist.title)\" playlist on GameFolio — \(playlist.games.count) games!"
    }

    private func emptyText(_ message: String) -> some View {
        Text(message)
            .font(.custom("Jersey25-Regular", size: 16))
            .foregroundColor(.gray)
            .frame(maxWidth: .infinity)
            .padding()
    }
}

#Preview {
    let store = GamefolioStore()
    store.currentUser = store.users.first
    return ProfileView()
        .environmentObject(store)
}
