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
                        StatCardView(value: friend.playlistsCreated, label: "Playlists")
                        StatCardView(value: friend.gamesPlayed, label: "Games")
                        StatCardView(value: friend.friends.count, label: "Friends")
                    }

                    // Favorite game
                    if let favorite = favoriteGame(friend) {
                        FavoriteGameCardView(game: favorite)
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
                                PlaylistRowView(playlist: playlist, editable: false)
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

    // Highest-rated game in the library (tie-break by hours played).
    private func favoriteGame(_ user: User) -> Game? {
        user.library.max { a, b in
            a.rating != b.rating ? a.rating < b.rating : a.hours < b.hours
        }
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
