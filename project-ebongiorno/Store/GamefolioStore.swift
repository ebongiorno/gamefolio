//
//  GamefolioStore.swift
//  project-ebongiorno
//
//  Created by Brian Hlonggul on 6/23/26.
//
//  Shared app state: the current user and the global game catalog.
//  Created once at the app entry and injected with .environmentObject.
//

import Foundation
import SwiftUI
import Combine

class GamefolioStore: ObservableObject {
    @Published var users: [User]
    @Published var catalog: [Game]
    @Published var currentUser: User?

    // A throwaway browsing account used before anyone logs in. The app opens
    // straight into the tabs as this guest; logging in swaps it for a real user.
    let guest: User

    // True only when signed into a real account (not the guest).
    var isLoggedIn: Bool {
        guard let currentUser else { return false }
        return currentUser !== guest
    }

    init() {
        let sample = [
            Game("Hollow Knight", by: "Team Cherry", hours: 32, rating: 5, genre: .adventure, imageName: "hollowknight"),
            Game("Stardew Valley", by: "ConcernedApe", hours: 80, rating: 5, genre: .simulation, imageName: "stardewvalley"),
            Game("Hades", by: "Supergiant", hours: 45, rating: 5, genre: .action, imageName: "hades"),
            Game("Celeste", by: "Maddy Makes Games", hours: 12, rating: 4, genre: .platformer, imageName: "celeste"),
            Game("Elden Ring", by: "FromSoftware", hours: 60, rating: 5, genre: .rpg, imageName: "eldenring"),
            Game("Tetris", by: "Nintendo", hours: 10, rating: 4, genre: .puzzle, imageName: "tetris")
        ]
        self.catalog = sample

        //JSON loading data here
        if let database = JSONDataManager.shared.load() {
            self.users = database.users.map {
                User(
                    id: $0.id,
                    name: $0.name,
                    username: $0.username,
                    password: $0.password
                )
            }
            
            let guest = User(
                name: "Guest",
                username: "guest",
                password: ""
            )
            self.guest = guest
            self.currentUser = guest

            return
        }
        //END of JSON loading data
        
        let test = User(name: "Test", username: "test", password: "123")
        test.bio = "Cozy-game enjoyer & FPS goblin. Always taking recs."
        test.library = Array(sample.prefix(4))
        test.addPlaylist(Playlist(title: "Cozy nights",
                                   description: "Relaxing picks",
                                   games: [sample[1], sample[3]]))
        test.addPlaylist(Playlist(title: "Boss Rush",
                                   description: "Hard-hitting action",
                                   games: [sample[2], sample[4]]))
        test.addPlaylist(Playlist(title: "Quick Picks",
                                   description: "One and done",
                                   games: [sample[5]]))
        test.addFriend(User(name: "Emily Bongiorno", username: "emilyplays", password: ""))
        test.addFriend(User(name: "Emma Lopez", username: "emmagames", password: ""))
        self.users = [test]

        let guest = User(name: "Guest", username: "guest", password: "")
        self.guest = guest
        self.currentUser = guest
    }

    func login(username: String, password: String) -> Bool {
        guard let match = users.first(where: { $0.username == username }),
              match.checkPassword(password) else { return false }
        currentUser = match
        return true
    }

    func register(name: String, username: String, password: String) -> Bool {
        guard !users.contains(where: { $0.username == username }) else { return false }
        let user = User(name: name, username: username, password: password)
        users.append(user)
        currentUser = user
        return true
    }

    func logout() { currentUser = guest }
    
    private func savedGame(from game: Game) -> SavedGame {
        SavedGame(
            id: game.id,
            title: game.title,
            dev: game.dev,
            hours: game.hours,
            rating: game.rating
        )
    }
    
    private func savedPlaylist(from playlist: Playlist) -> SavedPlaylist {
        SavedPlaylist(
            id: playlist.id,
            title: playlist.title,
            description: playlist.description,
            games: playlist.games.map(savedGame)
        )
    }
    
    private func savedUser(from user: User) -> SavedUser {
        SavedUser(
            id: user.id,
            name: user.name,
            username: user.username,
            password: user.passwordForPersistence,
            library: user.library.map(savedGame),
            playlists: user.playlists.map(savedPlaylist)
        )
    }
    
    func saveUsers() {
        let database = SavedDatabase(
            users: users.map(savedUser)
        )
        JSONDataManager.shared.save(database)
    }
}
