//
//  AddToPlaylistSheet.swift
//  project-ebongiorno
//
//  Created by Brian Hlonggul on 6/23/26.
//
//  Sheet to add a game to an existing playlist or to a brand-new one.
//

import SwiftUI

struct AddToPlaylistSheet: View {
    @EnvironmentObject var store: GamefolioStore
    @Environment(\.dismiss) private var dismiss
    let game: Game

    @State private var newName = ""

    private let navy = Color(red: 0.02, green: 0.09, blue: 0.33)

    private var trimmedName: String {
        newName.trimmingCharacters(in: .whitespaces)
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()

                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        Text("Add \u{201C}\(game.title)\u{201D} to a playlist")
                            .font(.custom("Jersey25-Regular", size: 20))
                            .foregroundColor(.gray)

                        // New playlist
                        VStack(alignment: .leading, spacing: 8) {
                            Text("New Playlist")
                                .modifier(fontMod(size: 20))
                            HStack {
                                TextField("", text: $newName, prompt: Text("Playlist name").foregroundColor(.gray))
                                    .padding()
                                    .background(Color.gray.opacity(0.2))
                                    .cornerRadius(8)
                                    .foregroundStyle(.white)
                                Button {
                                    createPlaylist()
                                } label: {
                                    Text("Create")
                                        .font(.custom("Jersey25-Regular", size: 16))
                                        .padding(.horizontal, 16)
                                        .padding(.vertical, 12)
                                        .background(Capsule().fill(navy))
                                        .foregroundColor(.white)
                                }
                                .opacity(trimmedName.isEmpty ? 0.4 : 1)
                                .disabled(trimmedName.isEmpty)
                            }
                        }

                        // Existing playlists
                        if let user = store.currentUser, !user.playlists.isEmpty {
                            Text("Your Playlists")
                                .modifier(fontMod(size: 20))

                            VStack(spacing: 12) {
                                ForEach(user.playlists) { playlist in
                                    playlistRow(playlist)
                                }
                            }
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("Add to Playlist")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(.black, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { dismiss() }
                        .foregroundColor(.white)
                }
            }
        }
    }

    private func playlistRow(_ playlist: Playlist) -> some View {
        let contains = playlist.games.contains { $0.id == game.id }
        return Button {
            add(to: playlist)
        } label: {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(playlist.title)
                        .modifier(fontMod(size: 18))
                    Text("\(playlist.games.count) games")
                        .font(.custom("Jersey25-Regular", size: 13))
                        .foregroundColor(.gray)
                }
                Spacer()
                Image(systemName: contains ? "checkmark.circle.fill" : "plus.circle")
                    .foregroundColor(contains ? .green : .white)
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.gray.opacity(0.2))
            .cornerRadius(12)
        }
        .buttonStyle(.plain)
        .disabled(contains)
    }

    private func add(to playlist: Playlist) {
        guard let user = store.currentUser else { return }
        if !playlist.games.contains(where: { $0.id == game.id }) {
            playlist.games.append(game)
            store.currentUser = user   // nudge so counts refresh
            store.persistGuest()
        }
        dismiss()
    }

    private func createPlaylist() {
        guard let user = store.currentUser, !trimmedName.isEmpty else { return }
        user.addPlaylist(Playlist(title: trimmedName, games: [game]))
        store.currentUser = user
        store.persistGuest()
        dismiss()
    }
}

#Preview {
    let store = GamefolioStore()
    store.currentUser = store.users.first
    return AddToPlaylistSheet(game: store.catalog[4])
        .environmentObject(store)
}
