//
//  PersistenceModels.swift
//  project-ebongiorno
//
//  Created by Emily Bongiorno on 6/23/26.
//
//  Codable snapshots of the live model (Game/Playlist/User are reference types
//  with @Published props, so they don't encode directly). Saved to disk via
//  JSONDataManager.
//

import Foundation

struct GameSnapshot: Codable {
    var id: UUID
    var title: String
    var dev: String
    var hours: Double
    var rating: Int
    var genre: Genre
    var imageName: String?
    var imageData: Data?

    init(_ g: Game) {
        id = g.id; title = g.title; dev = g.dev
        hours = g.hours; rating = g.rating; genre = g.genre
        imageName = g.imageName; imageData = g.imageData
    }

    var game: Game {
        Game(id: id, title, by: dev, hours: hours, rating: rating, genre: genre, imageName: imageName, imageData: imageData)
    }
}

struct PlaylistSnapshot: Codable {
    var id: UUID
    var title: String
    var description: String
    var games: [GameSnapshot]

    init(_ p: Playlist) {
        id = p.id; title = p.title; description = p.description
        games = p.games.map(GameSnapshot.init)
    }

    var playlist: Playlist {
        Playlist(id: id, title: title, description: description, games: games.map(\.game))
    }
}

// The local profile we persist (the guest's work: profile + library + playlists).
struct GuestSnapshot: Codable {
    var name: String
    var bio: String
    var avatarData: Data?
    var library: [GameSnapshot]
    var playlists: [PlaylistSnapshot]
}

// A full registered account. `friends` holds friend IDs, re-linked after decode.
struct UserSnapshot: Codable {
    var id: UUID
    var name: String
    var username: String
    var password: String
    var bio: String
    var avatarData: Data?
    var library: [GameSnapshot]
    var playlists: [PlaylistSnapshot]
    var friends: [UUID]

    init(_ u: User) {
        id = u.id; name = u.name; username = u.username
        password = u.passwordForPersistence
        bio = u.bio; avatarData = u.avatarData
        library = u.library.map(GameSnapshot.init)
        playlists = u.playlists.map(PlaylistSnapshot.init)
        friends = u.friends.map { $0.id }
    }

    // Rebuilds the user WITHOUT friends (those are re-linked separately by id).
    func makeUser() -> User {
        User(
            id: id, name: name, username: username, password: password,
            bio: bio, avatarData: avatarData,
            library: library.map(\.game),
            playlists: playlists.map(\.playlist)
        )
    }
}
