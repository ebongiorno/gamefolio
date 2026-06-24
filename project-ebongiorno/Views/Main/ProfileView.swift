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
    @State private var showingSettings = false
    @State private var showingFindFriends = false
    @State private var section: ProfileSection = .playlists

    private let navy = Color(red: 0.02, green: 0.09, blue: 0.33)

    // Which list shows under the stat cards.
    private enum ProfileSection: String, CaseIterable, Identifiable {
        case playlists = "Playlists", friends = "Friends"
        var id: String { rawValue }
    }

    var body: some View {
        ZStack {
            Theme.background.ignoresSafeArea()

            if let user = store.currentUser {
                profileContent(user)
            }
        }
        .sheet(isPresented: $showingLogin) {
            LoginView()
                .environmentObject(store)
        }
    }

    // MARK: - Profile (guest and logged-in share this; friends are gated)

    private func profileContent(_ user: User) -> some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                // Settings
                HStack {
                    Spacer()
                    Button {
                        showingSettings = true
                    } label: {
                        Image(systemName: "gearshape.fill")
                            .font(.system(size: 22))
                            .foregroundColor(.primary)
                    }
                }

                // Header
                VStack(spacing: 4) {
                    AvatarView(data: user.avatarData, size: 70)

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

                // Guest: invite to create a real account (data carries over)
                if !store.isLoggedIn {
                    Button {
                        showingLogin = true
                    } label: {
                        Text("Log In / Sign Up")
                            .font(.custom("Jersey25-Regular", size: 20))
                            .foregroundColor(.white)   // on navy accent
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 10)
                            .background(Capsule().fill(navy))
                    }
                    .foregroundColor(.white)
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
                case .friends:
                    if store.isLoggedIn {
                        friendList(user)
                    } else {
                        friendsLockedPrompt
                    }
                }
                }
                .padding(.bottom, 40)
                .padding()
            }
            .background(Theme.background)
        }
        .sheet(isPresented: $showingEditProfile) {
            EditProfileView(user: user)
                .environmentObject(store)
        }
        .sheet(isPresented: $showingSettings) {
            SettingsView()
                .environmentObject(store)
        }
        .sheet(isPresented: $showingFindFriends) {
            FindFriendsView()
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
                        NavigationLink(destination: PlaylistDetailView(playlist: playlist, editable: true)) {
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
                                .foregroundColor(.primary)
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
            // Add Friends
            Button {
                showingFindFriends = true
            } label: {
                HStack {
                    Image(systemName: "person.badge.plus")
                    Text("Add Friends")
                }
                .font(.custom("Jersey25-Regular", size: 18))
                .frame(maxWidth: .infinity)
                .padding(.vertical, 10)
                .background(Capsule().fill(navy))
                .foregroundColor(.white)   // on navy accent
            }

            if user.friends.isEmpty {
                emptyText("No friends yet.")
            } else {
                ForEach(user.friends) { friend in
                    NavigationLink(destination: FriendProfileView(friend: friend)) {
                        HStack(spacing: 12) {
                            AvatarView(data: friend.avatarData, size: 36)
                            VStack(alignment: .leading, spacing: 2) {
                                Text(friend.name)
                                    .modifier(fontMod(size: 20))
                                Text("@\(friend.username)")
                                    .font(.custom("Jersey25-Regular", size: 14))
                                    .foregroundColor(.gray)
                            }
                            Spacer()
                            Image(systemName: "chevron.right")
                                .foregroundColor(.gray)
                        }
                        .padding()
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color.gray.opacity(0.2))
                        .cornerRadius(12)
                    }
                    .buttonStyle(.plain)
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
                        .font(.custom("Jersey25-Regular", size: 22))
                        .foregroundColor(.white)   // on navy accent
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

    // Friends are the one guest-gated feature.
    private var friendsLockedPrompt: some View {
        VStack(spacing: 12) {
            Image(systemName: "person.2.fill")
                .font(.system(size: 36))
                .foregroundColor(.gray)
            Text("Log in or sign up to add friends.")
                .font(.custom("Jersey25-Regular", size: 16))
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
            Button {
                showingLogin = true
            } label: {
                Text("Log In / Sign Up")
                    .font(.custom("Jersey25-Regular", size: 18))
                    .foregroundColor(.white)   // on navy accent
                    .padding(.horizontal, 20)
                    .padding(.vertical, 8)
                    .background(Capsule().fill(navy))
            }
            .foregroundColor(.white)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 30)
    }

    // MARK: - Reusable pieces

    private func statCard(value: Int, label: String) -> some View {
        VStack(spacing: 4) {
            Text("\(value)")
                .font(.custom("Jersey25-Regular", size: 30))
                .foregroundColor(.white)   // on navy accent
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
