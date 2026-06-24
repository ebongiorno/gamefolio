//
//  GameListView.swift
//  project-ebongiorno
//
//  Created by Brian Hlonggul on 6/23/26.
//
//  "See All" destination: a full vertical list of games from a Home shelf.
//

import SwiftUI

struct GameListView: View {
    let title: String
    let games: [Game]

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            if games.isEmpty {
                Text("Nothing here yet.")
                    .font(.custom("Jersey25-Regular", size: 16))
                    .foregroundColor(.gray)
            } else {
                ScrollView {
                    VStack(spacing: 12) {
                        ForEach(games) { game in
                            HStack(spacing: 12) {
                                NavigationLink(destination: GameDetailView(game: game)) {
                                    HStack(spacing: 12) {
                                        GameArtView(game: game)
                                            .frame(width: 60, height: 60)
                                            .clipShape(RoundedRectangle(cornerRadius: 8))
                                        VStack(alignment: .leading, spacing: 4) {
                                            Text(game.title)
                                                .modifier(fontMod(size: 20))
                                            Text("by \(game.dev)")
                                                .font(.custom("Jersey25-Regular", size: 14))
                                                .foregroundColor(.gray)
                                            Text(game.genre.rawValue)
                                                .font(.custom("Jersey25-Regular", size: 14))
                                                .foregroundColor(.gray)
                                            HStack(spacing: 2) {
                                                ForEach(0..<max(game.rating, 0), id: \.self) { _ in
                                                    Image(systemName: "star.fill")
                                                        .foregroundColor(.yellow)
                                                        .font(.caption)
                                                }
                                            }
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
                    }
                    .padding()
                }
            }
        }
        .navigationTitle(title)
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(.black, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbarColorScheme(.dark, for: .navigationBar)
    }
}

#Preview {
    let store = GamefolioStore()
    store.currentUser = store.users.first
    return NavigationStack {
        GameListView(title: "Top Rated", games: store.catalog)
    }
    .environmentObject(store)
}
