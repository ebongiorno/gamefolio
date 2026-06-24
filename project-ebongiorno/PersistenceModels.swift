//
//  PersistenceModels.swift
//  project-ebongiorno
//
//  Created by Emily Bongiorno on 6/23/26.
//

import Foundation

struct SavedGame: Codable {
    var id: UUID
    var title: String
    var dev: String
    var hours: Double
    var rating: Int
}

struct SavedPlaylist: Codable {
    var id: UUID
    var title: String
    var description: String
    var games: [SavedGame]
}

struct SavedUser: Codable {
    var id: UUID
    var name: String
    var username: String
    var password: String
    var library: [SavedGame]
    var playlists: [SavedPlaylist]
}

struct SavedDatabase: Codable {
    var users: [SavedUser]
}
