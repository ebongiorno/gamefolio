//
//  PlaylistRowView.swift
//  project-ebongiorno
//
//  Created by Brian Hlonggul on 6/24/26.
//
//  Unified list-style playlist row used across Library, Profile, Search, the
//  Home "See All" list, and friend profiles — taps through to the playlist and
//  carries the consistent share button.
//

import SwiftUI

struct PlaylistRowView: View {
    @ObservedObject var playlist: Playlist
    var editable: Bool = false
    var showShare: Bool = true

    var body: some View {
        HStack(spacing: 12) {
            NavigationLink(destination: PlaylistDetailView(playlist: playlist, editable: editable)) {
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
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)

            if showShare {
                PlaylistShareLink(playlist: playlist)
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.gray.opacity(0.2))
        .cornerRadius(12)
    }
}

#Preview {
    let store = GamefolioStore()
    return NavigationStack {
        VStack {
            ForEach(store.users.first!.playlists) { PlaylistRowView(playlist: $0) }
        }
        .padding()
        .background(Theme.background)
    }
    .environmentObject(store)
}
