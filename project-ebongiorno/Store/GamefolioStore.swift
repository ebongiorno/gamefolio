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

    // A playlist the app should open, set from a gamefolio://playlist/<id> link.
    @Published var deepLinkPlaylistID: UUID?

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
            Game("Tetris", by: "Nintendo", hours: 10, rating: 4, genre: .puzzle, imageName: "tetris"),
            Game("Undertale", by: "Toby Fox", hours: 20, rating: 5, genre: .rpg, imageName: "undertale"),
            Game("Deltarune", by: "Toby Fox", hours: 15, rating: 5, genre: .rpg, imageName: "deltarune")
        ]
        self.catalog = sample

        // Restore persisted accounts, or seed a starter account on first launch.
        if let saved = JSONDataManager.shared.load([UserSnapshot].self, from: Self.accountsFile) {
            self.users = Self.rebuiltUsers(from: saved)
        } else {
            self.users = Self.seededUsers(sample)
        }

        let guest = User(name: "Guest", username: "guest", password: "")
        self.guest = guest
        self.currentUser = guest
        loadGuestData(into: guest)
        restoreSession()   // re-enter the last logged-in account, if any
    }

    // Starter data on first launch (before anything is persisted). All three are
    // real accounts (password "123") so Friends persists and has content to view.
    private static func seededUsers(_ sample: [Game]) -> [User] {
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
        test.addPlaylist(Playlist(title: "best games of all time",
                                   description: "Toby Fox supremacy",
                                   games: [sample[6], sample[7]]))

        let emily = User(name: "Emily Bongiorno", username: "emilyplays", password: "123")
        emily.bio = "RPG lifer. Currently lost in Elden Ring."
        emily.library = [sample[4], sample[2], sample[0]]
        emily.addPlaylist(Playlist(title: "Soulsborne",
                                    description: "Prepare to die",
                                    games: [sample[4], sample[2]]))

        let emma = User(name: "Emma Lopez", username: "emmagames", password: "123")
        emma.bio = "Indie + cozy. Stardew forever."
        emma.library = [sample[1], sample[3], sample[5]]
        emma.addPlaylist(Playlist(title: "Chill Zone",
                                   description: "Wind-down games",
                                   games: [sample[1], sample[3]]))

        // test <-> emily start as mutual friends; emma is left addable.
        test.addFriend(emily)
        emily.addFriend(test)

        return [test, emily, emma]
    }

    // Rebuild accounts from snapshots, re-linking friends by id.
    private static func rebuiltUsers(from snapshots: [UserSnapshot]) -> [User] {
        let loaded = snapshots.map { $0.makeUser() }
        let byID = Dictionary(uniqueKeysWithValues: loaded.map { ($0.id, $0) })
        for (snap, user) in zip(snapshots, loaded) {
            user.friends = snap.friends.compactMap { byID[$0] }
        }
        return loaded
    }

    func login(username: String, password: String) -> Bool {
        guard let match = users.first(where: { $0.username == username }),
              match.checkPassword(password) else { return false }
        currentUser = match
        saveSession()
        return true
    }

    func register(name: String, username: String, password: String) -> Bool {
        guard !users.contains(where: { $0.username == username }) else { return false }
        let user = User(name: name, username: username, password: password)

        // Carry the guest's local work (bio, avatar, library, playlists) into
        // the new account, then reset the guest so it starts fresh.
        user.bio = guest.bio
        user.avatarData = guest.avatarData
        user.library = guest.library
        user.playlists = guest.playlists
        guest.name = "Guest"
        guest.username = "guest"
        guest.bio = ""
        guest.avatarData = nil
        guest.library = []
        guest.playlists = []

        users.append(user)
        currentUser = user
        saveSession()
        persist()   // saves the cleared guest + the new account
        return true
    }

    func logout() {
        currentUser = guest
        saveSession()   // clears the saved session (guest isn't a real account)
    }

    // Deep links only open your own playlists (data is local to this device).
    func myPlaylist(_ id: UUID) -> Playlist? {
        currentUser?.playlists.first { $0.id == id }
    }

    // MARK: - Session (remember the logged-in account across launches)
    // Stores the current real account's id in UserDefaults so relaunching
    // re-enters that account instead of dropping back to the guest.

    private static let sessionKey = "loggedInUserID"

    private func saveSession() {
        if let user = currentUser, user !== guest {
            UserDefaults.standard.set(user.id.uuidString, forKey: Self.sessionKey)
        } else {
            UserDefaults.standard.removeObject(forKey: Self.sessionKey)
        }
    }

    private func restoreSession() {
        guard let idString = UserDefaults.standard.string(forKey: Self.sessionKey),
              let id = UUID(uuidString: idString),
              let user = users.first(where: { $0.id == id }) else { return }
        currentUser = user
    }

    // MARK: - Friends (local, mutual)
    // Friends are other real accounts in `users`. Adding is instant and mutual:
    // each account ends up in the other's friends list. Persisted via persist()
    // (UserSnapshot re-links friends by UUID on reload).

    // Accounts that can be added — everyone except the current user.
    var friendCandidates: [User] {
        guard let me = currentUser else { return [] }
        return users.filter { $0.id != me.id }
    }

    func isFriend(_ other: User) -> Bool {
        currentUser?.friends.contains(where: { $0.id == other.id }) ?? false
    }

    func addFriend(_ other: User) {
        guard let me = currentUser, me.id != other.id else { return }
        me.addFriend(other)
        other.addFriend(me)
        currentUser = me   // republish so observing views refresh
        persist()
    }

    func removeFriend(_ other: User) {
        guard let me = currentUser else { return }
        me.removeFriend(other)
        other.removeFriend(me)
        currentUser = me
        persist()
    }

    // MARK: - Persistence (JSON files via JSONDataManager)
    // The guest is a local profile saved to guest.json; registered accounts are
    // saved to accounts.json. `persist()` writes both, so any change is safe
    // whoever is signed in.

    private static let guestFile = "guest.json"
    private static let accountsFile = "accounts.json"

    func persist() {
        persistGuest()
        persistAccounts()
    }

    private func persistAccounts() {
        JSONDataManager.shared.save(users.map(UserSnapshot.init), to: Self.accountsFile)
    }

    private func persistGuest() {
        let snapshot = GuestSnapshot(
            name: guest.name,
            bio: guest.bio,
            avatarData: guest.avatarData,
            library: guest.library.map(GameSnapshot.init),
            playlists: guest.playlists.map(PlaylistSnapshot.init)
        )
        JSONDataManager.shared.save(snapshot, to: Self.guestFile)
    }

    private func loadGuestData(into user: User) {
        guard let snapshot = JSONDataManager.shared.load(GuestSnapshot.self, from: Self.guestFile)
        else { return }
        user.name = snapshot.name
        user.bio = snapshot.bio
        user.avatarData = snapshot.avatarData
        user.library = snapshot.library.map(\.game)
        user.playlists = snapshot.playlists.map(\.playlist)
    }
}
