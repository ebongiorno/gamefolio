//
//  GameRowView.swift
//  project-ebongiorno
//
//  Created by Brian Hlonggul on 6/24/26.
//
//  Unified list-style game row used across Search, the Home "See All" lists,
//  and inside playlists: artwork thumbnail + details, with optional tap-through
//  to the game page and an optional add-to-playlist button.
//

import SwiftUI

struct GameRowView: View {
    @ObservedObject var game: Game
    var showAdd: Bool = true
    var navigates: Bool = true

    var body: some View {
        HStack(spacing: 12) {
            if navigates {
                NavigationLink(destination: GameDetailView(game: game)) {
                    content
                }
                .buttonStyle(.plain)
            } else {
                content
            }

            if showAdd {
                AddToPlaylistButton(game: game)
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.gray.opacity(0.2))
        .cornerRadius(12)
    }

    private var content: some View {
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
                            .font(.system(size: 10))
                    }
                }
            }
            Spacer()
        }
        .contentShape(Rectangle())
    }
}

#Preview {
    let store = GamefolioStore()
    return NavigationStack {
        VStack {
            GameRowView(game: store.catalog[0])
            GameRowView(game: store.catalog[1], showAdd: false, navigates: false)
        }
        .padding()
        .background(Theme.background)
    }
    .environmentObject(store)
}
