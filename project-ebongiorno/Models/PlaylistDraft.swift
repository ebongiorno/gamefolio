//
//  PlaylistDraft.swift
//  project-ebongiorno
//
//  Created by Emma Lopez on 6/23/26.
//
//  Holds the in-progress state for creating a playlist and the logic to
//  assemble games and build the final Playlist. This keeps CreatePlaylistView
//  focused on layout while the creation logic lives in its own type.
//

import SwiftUI
import Combine

class PlaylistDraft: ObservableObject {
    // Playlist being built.
    @Published var title: String = ""
    @Published var description: String = ""
    @Published var games: [Game] = []

    // Fields for the game currently being entered.
    @Published var gameTitle: String = ""
    @Published var gameDev: String = ""
    @Published var gameRating: Int = 0
    @Published var gameGenre: Genre = .other
    @Published var gameImageData: Data?

    // The current entry is complete enough to add.
    var canAddGame: Bool {
        !gameTitle.trimmingCharacters(in: .whitespaces).isEmpty &&
        !gameDev.trimmingCharacters(in: .whitespaces).isEmpty
    }

    // The playlist is ready to create (needs a name).
    var canCreate: Bool {
        !title.trimmingCharacters(in: .whitespaces).isEmpty
    }

    // Add the current entry to the games list, then clear the entry fields.
    func addGame() {
        guard canAddGame else { return }
        let game = Game(
            gameTitle.trimmingCharacters(in: .whitespaces),
            by: gameDev.trimmingCharacters(in: .whitespaces),
            rating: gameRating,
            genre: gameGenre,
            imageData: gameImageData
        )
        games.append(game)
        clearGameEntry()
    }

    // Remove a previously added game.
    func removeGame(_ game: Game) {
        games.removeAll { $0.id == game.id }
    }

    // Assemble the final Playlist from the draft.
    func buildPlaylist() -> Playlist {
        Playlist(
            title: title.trimmingCharacters(in: .whitespaces),
            description: description,
            games: games
        )
    }

    private func clearGameEntry() {
        gameTitle = ""
        gameDev = ""
        gameRating = 0
        gameGenre = .other
        gameImageData = nil
    }
}
