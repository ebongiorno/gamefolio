//
//  FriendProfileView.swift
//  project-ebongiorno
//
//  Created by Brian Hlonggul on 6/24/26.
//
//  Read-only view of a friend: their info, stats, favorite game, and playlists,
//  plus a Remove Friend action. Pushed from ProfileView's friend list.
//

import SwiftUI

struct FriendProfileView: View {
    @EnvironmentObject var store: GamefolioStore
    @Environment(\.dismiss) private var dismiss
    @ObservedObject var friend: User

    private let navy = Color(red: 0.02, green: 0.09, blue: 0.33)

    var body: some View {
        ZStack {
            Theme.background.ignoresSafeArea()

            ScrollView {
                VStack(spacing: 20) {
                    // Header
                    VStack(spacing: 4) {
                        AvatarView(data: friend.avatarData, size: 70)
                        Text(friend.name)
                            .modifier(fontMod(size: 35))
                        Text("@\(friend.username)")
                            .font(.custom("Jersey25-Regular", size: 20))
                            .foregroundColor(.gray)
                    }

                    if !friend.bio.isEmpty {
                        Text(friend.bio)
                            .font(.custom("Jersey25-Regular", size: 18))
                            .foregroundColor(.gray)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                    }

                    // Stats
                    HStack(spacing: 16) {
                        statCard(value: friend.playlistsCreated, label: "Playlists")
                        statCard(value: friend.gamesPlayed, label: "Games")
                        statCard(value: friend.friends.count, label: "Friends")
                    }

                    // Favorite game
                    if let favorite = favoriteGame(friend) {
                        favoriteGameCard(favorite)
                    }

                    // Their playlists
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Playlists")
                            .font(.custom("Jersey25-Regular", size: 20))
                            .foregroundColor(.gray)
                            .frame(maxWidth: .infinity, alignment: .leading)

                        if friend.playlists.isEmpty {
                            Text("No playlists yet.")
                                .font(.custom("Jersey25-Regular", size: 16))
                                .foregroundColor(.gray)
                                .frame(maxWidth: .infinity)
                                .padding()
                        } else {
                            ForEach(friend.playlists) { playlist in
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
                                    .padding()
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .background(Color.gray.opacity(0.2))
                                    .cornerRadius(12)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }

                    // Remove friend
                    Button {
                        store.removeFriend(friend)
                        dismiss()
                    } label: {
                        Text("Remove Friend")
                            .font(.custom("Jersey25-Regular", size: 18))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 10)
                            .background(Capsule().fill(Color.red.opacity(0.8)))
                            .foregroundColor(.white)
                    }
                    .padding(.top, 8)
                }
                .padding()
                .padding(.bottom, 40)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(Theme.background, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
    }

    // MARK: - Reusable pieces (mirror ProfileView's, which are private to it)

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
}

#Preview {
    let store = GamefolioStore()
    store.currentUser = store.users.first
    let friend = store.users.first(where: { $0.username == "emilyplays" }) ?? store.users[0]
    return NavigationStack {
        FriendProfileView(friend: friend)
    }
    .environmentObject(store)
}
