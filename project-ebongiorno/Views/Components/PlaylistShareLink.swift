//
//  PlaylistShareLink.swift
//  project-ebongiorno
//
//  Created by Brian Hlonggul on 6/24/26.
//
//  The single, consistent "share this playlist" affordance used everywhere a
//  playlist appears, so the share icon and text are identical app-wide.
//

import SwiftUI

struct PlaylistShareLink: View {
    let playlist: Playlist

    var body: some View {
        ShareLink(item: Self.shareText(for: playlist)) {
            Image(systemName: "square.and.arrow.up")
                .foregroundColor(.primary)
        }
        // Without this, inside a List the share button captures the whole row's
        // tap (so tapping the row opened Share instead of the playlist).
        .buttonStyle(.borderless)
    }

    static func url(for playlist: Playlist) -> URL? {
        URL(string: "gamefolio://playlist/\(playlist.id.uuidString)")
    }

    static func shareText(for playlist: Playlist) -> String {
        var text = "Check out the \u{201C}\(playlist.title)\u{201D} playlist on GameFolio — \(playlist.games.count) games!"
        if let url = url(for: playlist) {
            text += "\n\(url.absoluteString)"
        }
        return text
    }
}
