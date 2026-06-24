//
//  User.swift
//
//
//  Created by Emily Bongiorno on 6/21/26.
//
import Foundation
import SwiftUI
import Combine

class User: ObservableObject, Identifiable, Equatable {
    
    let id: UUID
    
    //Basic account information
    @Published var name: String
    @Published var username: String
    @Published var bio: String = ""
    @Published var avatarData: Data?
    private var password: String
    var passwordForPersistence: String {
        password
    }

    func updatePassword(_ newPassword: String) {
        password = newPassword
    }
    
    //Statistics
    var gamesPlayed: Int {
        library.count
    }
    var playlistsCreated: Int {
        playlists.count
    }

    //Lists
    @Published var library: [Game] = []
    @Published var playlists: [Playlist]
    @Published var friends: [User]
    
    //Initializer
    init(
        id: UUID = UUID(),
        name: String,
        username: String,
        password: String
    ) {
        self.id = id
        self.name = name
        self.username = username
        self.password = password
        self.playlists = []
        self.friends = []
    }

    //Overload for testing
    init(
        id: UUID = UUID(),
        name: String,
        username: String,
        password: String,
        bio: String = "",
        avatarData: Data? = nil,
        library: [Game] = [],
        playlists: [Playlist] = [],
        friends: [User] = []
    ) {
        self.id = id
        self.name = name
        self.username = username
        self.password = password
        self.bio = bio
        self.avatarData = avatarData
        self.library = library
        self.playlists = playlists
        self.friends = friends
    }
    
    //ID comparision
    static func == (lhs: User, rhs: User) -> Bool {
        lhs.id == rhs.id
    }
    
    //Friend management
    func addFriend(_ user: User) {
        for friend in friends {
            if friend.username == user.username {
                return // already a friend
            }
        }
        //closure faster?
        //if !friends.contains(where: { $0.username == user.username })
        friends.append(user)
    }
    
    func removeFriend(_ user: User) {
        //friends.removeAll { $0.username == user.username }
        if let index = friends.firstIndex(of: user) {
            friends.remove(at: index)
        }
    }
    
    // Playlist management
    func addPlaylist(_ playlist: Playlist) {
        playlists.append(playlist)
    }

    // Library management
    func addToLibrary(_ game: Game) {
        if !library.contains(where: { $0.id == game.id }) {
            library.append(game)
        }
    }
    
    // Password verification
    func checkPassword(_ password: String) -> Bool {
        return self.password == password
    }
}
