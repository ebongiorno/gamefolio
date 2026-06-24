//
//  PlaylistDetail.swift
//
//
//  Created by Emma Lopez on 6/22/26.
//

import SwiftUI

struct PlaylistDetailView: View {
    @EnvironmentObject var store: GamefolioStore
    @ObservedObject var playlist: Playlist
    // Only the owner's playlists are editable; friend/discovery views are read-only.
    var editable: Bool = false

    @State private var isEditing = false
    @State private var editingGame: Game?

    var body: some View {
        ZStack {
            Theme.background.ignoresSafeArea()

            VStack(alignment: .leading, spacing: 20) {
                // Header
                Text(playlist.title)
                    .font(.custom("Jersey25-Regular", size: 35))
                    .bold()
                    .foregroundColor(.primary)

                if !playlist.description.isEmpty {
                    Text(playlist.description)
                        .font(.custom("Jersey25-Regular", size: 20))
                        .foregroundColor(.primary.opacity(0.9))
                }

                Text("\(playlist.games.count) games")
                    .font(.custom("Jersey25-Regular", size: 16))
                    .foregroundColor(.gray)

                Divider().background(Color.primary)

                if playlist.games.isEmpty {
                    Text("No games in this playlist.")
                        .font(.custom("Jersey25-Regular", size: 16))
                        .foregroundColor(.gray)
                        .frame(maxWidth: .infinity)
                        .padding(.top, 30)
                    Spacer()
                } else if editable {
                    editableList
                } else {
                    readOnlyList
                }
            }
            .padding()
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(Theme.background, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbar {
            if editable && !playlist.games.isEmpty {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(isEditing ? "Done" : "Edit") { isEditing.toggle() }
                        .foregroundColor(.primary)
                }
            }
        }
        .sheet(item: $editingGame) { game in
            EditGameView(game: game)
                .environmentObject(store)
        }
    }

    // Editable: a styled List so each game has swipe-to-Delete / Edit, plus the
    // standard edit-mode minus button via the Edit toolbar toggle.
    private var editableList: some View {
        List {
            ForEach(playlist.games) { game in
                PlaylistGameRow(game: game)
                    .listRowBackground(Color.clear)
                    .listRowSeparator(.hidden)
                    .listRowInsets(EdgeInsets(top: 6, leading: 0, bottom: 6, trailing: 0))
                    .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                        Button(role: .destructive) {
                            remove(game)
                        } label: {
                            Label("Delete", systemImage: "trash")
                        }
                        Button {
                            editingGame = game
                        } label: {
                            Label("Edit", systemImage: "pencil")
                        }
                        .tint(.blue)
                    }
            }
            .onDelete(perform: deleteAt)
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
        .environment(\.editMode, .constant(isEditing ? .active : .inactive))
    }

    private var readOnlyList: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                ForEach(playlist.games) { game in
                    PlaylistGameRow(game: game)
                }
            }
        }
    }

    private func remove(_ game: Game) {
        playlist.games.removeAll { $0.id == game.id }
        store.persist()
    }

    private func deleteAt(_ offsets: IndexSet) {
        playlist.games.remove(atOffsets: offsets)
        store.persist()
    }
}

// Observes the game so inline edits (rating/hours/genre/title) refresh the row.
private struct PlaylistGameRow: View {
    @ObservedObject var game: Game

    var body: some View {
        VStack(alignment: .leading) {
            Text(game.title)
                .foregroundColor(.primary)
            Text("by \(game.dev)")
                .font(.caption)
                .foregroundColor(.gray)
            Text(game.genre.rawValue)
                .font(.caption)
                .foregroundColor(.gray)
            HStack(spacing: 2) {
                ForEach(0..<game.rating, id: \.self) { _ in
                    Image(systemName: "star.fill")
                        .foregroundColor(.yellow)
                        .font(.caption)
                }
            }
        }
        .font(.custom("Jersey25-Regular", size: 18))
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.gray.opacity(0.2))
        .cornerRadius(10)
    }
}

#Preview {
    let store = GamefolioStore()
    return NavigationStack {
        PlaylistDetailView(
            playlist: Playlist(title: "Favorites",
                               description: "My favorite games :))",
                               games: [Game("Halo", by: "Bungie", rating: 5),
                                       Game("Counter-Strike 2", by: "Valve", rating: 3)]),
            editable: true
        )
    }
    .environmentObject(store)
}
