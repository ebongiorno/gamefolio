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
            Theme.background.ignoresSafeArea()

            if games.isEmpty {
                Text("Nothing here yet.")
                    .font(.custom("Jersey25-Regular", size: 16))
                    .foregroundColor(.gray)
            } else {
                ScrollView {
                    VStack(spacing: 12) {
                        ForEach(games) { game in
                            GameRowView(game: game)
                        }
                    }
                    .padding()
                }
            }
        }
        .navigationTitle(title)
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(Theme.background, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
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
