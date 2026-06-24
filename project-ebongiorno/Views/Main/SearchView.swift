//
//  SearchView.swift
//  project-ebongiorno
//
//  Created by Brian Hlonggul on 6/23/26.
//
//  Searches the catalog (games) and the user's playlists by title, with a
//  genre filter bar pinned at the bottom that narrows both lists.
//

import SwiftUI

struct SearchView: View {
    @EnvironmentObject var store: GamefolioStore
    @State private var searchText = ""
    @State private var selectedGenre: Genre? = nil   // nil = All

    private let navy = Theme.accent

    private var trimmed: String {
        searchText.trimmingCharacters(in: .whitespaces).lowercased()
    }

    // Catalog games matching the search text and the selected genre.
    private var gameResults: [Game] {
        var games = store.catalog
        if let genre = selectedGenre {
            games = games.filter { $0.genre == genre }
        }
        if !trimmed.isEmpty {
            games = games.filter { $0.title.lowercased().contains(trimmed) }
        }
        return games
    }

    // The user's playlists matching the search text; when a genre is selected,
    // only playlists that contain a game of that genre.
    private var playlistResults: [Playlist] {
        var playlists = store.currentUser?.playlists ?? []
        if let genre = selectedGenre {
            playlists = playlists.filter { pl in pl.games.contains { $0.genre == genre } }
        }
        if !trimmed.isEmpty {
            playlists = playlists.filter { $0.title.lowercased().contains(trimmed) }
        }
        return playlists
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Theme.background.ignoresSafeArea()

                VStack(alignment: .leading, spacing: 12) {
                    Text("Search")
                        .modifier(fontMod(size: 35))
                        .padding(.horizontal)
                        .padding(.top)

                    TextField("Search games & playlists", text: $searchText)
                        .modifier(fontMod(size: 18))
                        .padding(10)
                        .background(Color.gray.opacity(0.2))
                        .cornerRadius(8)
                        .padding(.horizontal)

                    ScrollView {
                        VStack(alignment: .leading, spacing: 12) {
                            if !playlistResults.isEmpty {
                                sectionHeader("Playlists")
                                ForEach(playlistResults) { playlistRow($0) }
                            }

                            if !gameResults.isEmpty {
                                sectionHeader("Games")
                                ForEach(gameResults) { gameRow($0) }
                            }

                            if playlistResults.isEmpty && gameResults.isEmpty {
                                Text("No results.")
                                    .font(.custom("Jersey25-Regular", size: 16))
                                    .foregroundColor(.gray)
                                    .frame(maxWidth: .infinity)
                                    .padding(.top, 40)
                            }
                        }
                        .padding(.horizontal)
                    }

                    genreBar
                }
            }
            .toolbar(.hidden, for: .navigationBar)
        }
    }

    // MARK: - Rows

    private func sectionHeader(_ title: String) -> some View {
        Text(title)
            .font(.custom("Jersey25-Regular", size: 22))
            .foregroundColor(.gray)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.top, 4)
    }

    private func gameRow(_ game: Game) -> some View {
        HStack(spacing: 12) {
            NavigationLink(destination: GameDetailView(game: game)) {
                HStack(spacing: 12) {
                    GameArtView(game: game)
                        .frame(width: 50, height: 50)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                    VStack(alignment: .leading, spacing: 4) {
                        Text(game.title)
                            .modifier(fontMod(size: 20))
                        Text("by \(game.dev)")
                            .font(.custom("Jersey25-Regular", size: 14))
                            .foregroundColor(.gray)
                    }
                    Spacer()
                }
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)

            AddToPlaylistButton(game: game)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.gray.opacity(0.2))
        .cornerRadius(12)
    }

    private func playlistRow(_ playlist: Playlist) -> some View {
        NavigationLink(destination: PlaylistDetailView(playlist: playlist, editable: true)) {
            HStack(spacing: 12) {
                Image(systemName: "music.note.list")
                    .font(.system(size: 22))
                    .foregroundColor(.primary)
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

    // MARK: - Genre filter bar (bottom)

    private var genreBar: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                chip(title: "All", selected: selectedGenre == nil) {
                    selectedGenre = nil
                }
                ForEach(Genre.allCases) { genre in
                    chip(title: genre.rawValue, selected: selectedGenre == genre) {
                        selectedGenre = genre
                    }
                }
            }
            .padding(.horizontal)
        }
        .padding(.vertical, 8)
    }

    private func chip(title: String, selected: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(.custom("Jersey25-Regular", size: 16))
                .padding(.horizontal, 14)
                .padding(.vertical, 6)
                .background(Capsule().fill(selected ? navy : Color.gray.opacity(0.2)))
                .foregroundColor(selected ? .white : .primary)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    let store = GamefolioStore()
    store.currentUser = store.users.first
    return SearchView()
        .environmentObject(store)
}
