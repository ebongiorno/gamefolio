//
//  HomeView.swift
//  project-ebongiorno
//
//  Created by Brian Hlonggul on 6/23/26.
//
//  App Store–style dashboard: vertical scroll of horizontal "shelves" mixing
//  the user's own content (playlists, recently added) with catalog discovery
//  (recommended, top rated, browse by genre). Guests see discovery only.
//

import SwiftUI

struct HomeView: View {
    @EnvironmentObject var store: GamefolioStore
    @State private var selectedGenre: Genre = .action

    private let navy = Color(red: 0.02, green: 0.09, blue: 0.33)

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    HStack(spacing: 12) {
                        Image("logo")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 40, height: 40)
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                        Text(headerText)
                            .modifier(fontMod(size: 35))
                        Spacer()
                    }
                    .padding(.horizontal)
                    .padding(.top)

                    // Personal shelves (hidden when empty)
                    if let user = store.currentUser {
                        if !user.playlists.isEmpty {
                            shelf("Your Playlists") {
                                PlaylistListView(title: "Your Playlists", playlists: user.playlists)
                            } content: {
                                ForEach(user.playlists) { playlistCard($0) }
                            }
                        }
                        if !user.library.isEmpty {
                            shelf("Recently Added") {
                                GameListView(title: "Recently Added", games: Array(user.library.reversed()))
                            } content: {
                                ForEach(Array(user.library.reversed())) { gameCard($0) }
                            }
                        }
                    }

                    // Discovery shelves (everyone)
                    if !recommended.isEmpty {
                        shelf("Recommended for You") {
                            GameListView(title: "Recommended for You", games: recommended)
                        } content: {
                            ForEach(recommended) { gameCard($0) }
                        }
                    }

                    shelf("Top Rated") {
                        GameListView(title: "Top Rated", games: topRated)
                    } content: {
                        ForEach(topRated) { gameCard($0) }
                    }

                    // Browse by Genre
                    VStack(alignment: .leading, spacing: 10) {
                        let genreGames = store.catalog.filter { $0.genre == selectedGenre }

                        HStack {
                            Text("Browse by Genre")
                                .font(.custom("Jersey25-Regular", size: 22))
                                .foregroundColor(.gray)
                            Spacer()
                            NavigationLink(destination: GameListView(title: selectedGenre.rawValue, games: genreGames)) {
                                Text("See All")
                                    .font(.custom("Jersey25-Regular", size: 16))
                                    .foregroundColor(.primary)
                            }
                        }
                        .padding(.horizontal)

                        genreChips

                        if genreGames.isEmpty {
                            Text("No \(selectedGenre.rawValue) games yet.")
                                .font(.custom("Jersey25-Regular", size: 14))
                                .foregroundColor(.gray)
                                .padding(.horizontal)
                        } else {
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 12) {
                                    ForEach(genreGames) { gameCard($0) }
                                }
                                .padding(.horizontal)
                            }
                        }
                    }

                    Spacer(minLength: 20)
                }
            }
            .background(Theme.background.ignoresSafeArea())
            .toolbar(.hidden, for: .navigationBar)
        }
    }

    // MARK: - Shelf + cards

    private func shelf<Content: View, Destination: View>(
        _ title: String,
        @ViewBuilder destination: () -> Destination,
        @ViewBuilder content: () -> Content
    ) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text(title)
                    .font(.custom("Jersey25-Regular", size: 22))
                    .foregroundColor(.gray)
                Spacer()
                NavigationLink(destination: destination()) {
                    Text("See All")
                        .font(.custom("Jersey25-Regular", size: 16))
                        .foregroundColor(.primary)
                }
            }
            .padding(.horizontal)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    content()
                }
                .padding(.horizontal)
            }
        }
    }

    private func playlistCard(_ playlist: Playlist) -> some View {
        NavigationLink(destination: PlaylistDetailView(playlist: playlist, editable: true)) {
            VStack(alignment: .leading, spacing: 6) {
                Image(systemName: "music.note.list")
                    .font(.system(size: 26))
                    .foregroundColor(.primary)
                Spacer(minLength: 0)
                Text(playlist.title)
                    .modifier(fontMod(size: 18))
                    .lineLimit(2)
                Text("\(playlist.games.count) games")
                    .font(.custom("Jersey25-Regular", size: 13))
                    .foregroundColor(.gray)
            }
            .padding()
            .frame(width: 150, height: 130, alignment: .leading)
            .background(Color.gray.opacity(0.2))
            .cornerRadius(12)
        }
        .buttonStyle(.plain)
    }

    private func gameCard(_ game: Game) -> some View {
        NavigationLink(destination: GameDetailView(game: game)) {
            VStack(alignment: .leading, spacing: 6) {
                GameArtView(game: game)
                    .frame(width: 160, height: 90)
                    .clipShape(RoundedRectangle(cornerRadius: 8))

                Text(game.title)
                    .modifier(fontMod(size: 16))
                    .lineLimit(1)
                Text(game.genre.rawValue)
                    .font(.custom("Jersey25-Regular", size: 12))
                    .foregroundColor(.gray)
                    .lineLimit(1)
                stars(game.rating)
            }
            .padding(8)
            .frame(width: 176, alignment: .leading)
            .background(Color.gray.opacity(0.2))
            .cornerRadius(12)
        }
        .buttonStyle(.plain)
        .overlay(alignment: .topTrailing) {
            AddToPlaylistButton(game: game)
                .padding(12)
        }
    }

    private func stars(_ rating: Int) -> some View {
        HStack(spacing: 2) {
            ForEach(0..<max(rating, 0), id: \.self) { _ in
                Image(systemName: "star.fill")
                    .foregroundColor(.yellow)
                    .font(.system(size: 10))
            }
        }
    }

    private var genreChips: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(Genre.allCases) { genre in
                    Button {
                        selectedGenre = genre
                    } label: {
                        Text(genre.rawValue)
                            .font(.custom("Jersey25-Regular", size: 16))
                            .padding(.horizontal, 14)
                            .padding(.vertical, 6)
                            .background(
                                Capsule().fill(selectedGenre == genre ? navy : Color.gray.opacity(0.2))
                            )
                            .foregroundColor(selectedGenre == genre ? .white : .primary)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal)
        }
    }

    // MARK: - Data

    private var headerText: String {
        if let name = store.currentUser?.name, !name.isEmpty {
            return "Welcome, \(name)"
        }
        return "Discover Games"
    }

    private var topRated: [Game] {
        store.catalog.sorted { $0.rating > $1.rating }
    }

    // Catalog games matching the genres already in the library (and not owned).
    // Falls back to top-rated for guests / empty libraries.
    private var recommended: [Game] {
        let owned = store.currentUser?.library ?? []
        let ownedIDs = Set(owned.map { $0.id })
        let genres = Set(owned.map { $0.genre })
        let matches = store.catalog.filter { genres.contains($0.genre) && !ownedIDs.contains($0.id) }
        return matches.isEmpty ? topRated.filter { !ownedIDs.contains($0.id) } : matches
    }
}

#Preview {
    let store = GamefolioStore()
    store.currentUser = store.users.first
    return HomeView()
        .environmentObject(store)
}
