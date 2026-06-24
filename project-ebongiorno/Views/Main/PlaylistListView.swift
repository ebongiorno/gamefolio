//
//  PlaylistListView.swift
//  project-ebongiorno
//
//  Created by Brian Hlonggul on 6/23/26.
//
//  "See All" destination: a full vertical list of the user's playlists.
//

import SwiftUI

struct PlaylistListView: View {
    let title: String
    let playlists: [Playlist]

    var body: some View {
        ZStack {
            Theme.background.ignoresSafeArea()

            if playlists.isEmpty {
                Text("No playlists yet.")
                    .font(.custom("Jersey25-Regular", size: 16))
                    .foregroundColor(.gray)
            } else {
                ScrollView {
                    VStack(spacing: 12) {
                        ForEach(playlists) { playlist in
                            PlaylistRowView(playlist: playlist, editable: true)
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
    let user = store.users.first!
    return NavigationStack {
        PlaylistListView(title: "Your Playlists", playlists: user.playlists)
    }
    .environmentObject(store)
}
