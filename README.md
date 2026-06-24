# Project Title
Gamefolio

# Group Members
Emily Bongiorno  

Brian Hlonggul  

Emma Lopez

# Introduction
Gamers play many titles over the years and struggle to recall specific games or details when a friend asks for a recommendation. The information needed to make a good recommendation (store links, screenshots, genre, a short pitch) is scattered across Steam, console stores, and review sites, so assembling it takes time. Friends on the receiving end often forget the recommendation or do not have enough information to act on it.

How might we reduce the time it takes for a gamer to share a game with a friend?


# Stakeholder map

## Onion Diagram: 
![Onion Diagram](images/onion.png)

## Category 1: Resource Providers
1. People who play and are knowledgeable about games

## Category 2: Supporters & Beneficiaries of the Status Quo
1. Websites and companies with game review platforms

## Category 3: Complementary Organizations and Allies
1. Existing games
2. People who review games

## Category 4: Beneficiaries and Customers
1. People who play games
2. People who review games
3. People who want to find games

## Category 5: Opponents and Problem Makers
1. Websites and companies with game review platforms

## Category 6: Affected or Influential Bystanders
1. Game developers

# Requirements
1. The solution shall maintain a record of games the user has played.
2. The solution shall allow the user to find a specific game from their record quickly.
3. The solution shall allow the user to share a game with a friend.
4. The solution shall include enough information for the recipient to evaluate the game.
5. The solution shall be easy to use.

# Specifications
1. The user must be able to save a played game to their record in under 30 seconds.
2. The user must be able to locate a specific saved game within 15 seconds using search or category filters.
3. The user must be able to share a game with a friend in 3 taps or fewer and under 1 minute total.
4. Each shared game must display at least the title, genre, and a description or link to more details.
5. A first-time user must be able to save and share a game without instructions or a tutorial.

# Solution
Build a platform where users can save the games they have played, organize them into shareable playlists, and send a game or playlist to a friend in a few taps. Each shared item carries enough context (title, genre, a description or link) for the recipient to evaluate it quickly.

# Features
1. Game library. Save games you have played, with title, genre, cover, platform, and a short description or link.
2. Search and filter. Locate a specific saved game quickly by name or category.
3. Playlists. Create curated lists of games (single-game or multi-game) that can be shared.
4. Sharing. Send a game or playlist to a friend in three taps or fewer, with a copy-link option.
5. Profile. A profile screen showing playlists, games played, friends, and activity.
6. Friends. Connect with friends to send and receive recommendations.

# Code Contributions

## Brian Hlonggul

### Structs / Classes
- **Genre.swift** — An enum of nine game-genre categories (Action, Adventure, RPG, Platformer, Puzzle, Strategy, Simulation, Indie, Other). Conforms to `String`, `CaseIterable`, `Identifiable`, and `Codable`, so it drives SwiftUI pickers / `ForEach` loops and encodes cleanly for persistence.
- **GamefolioStore.swift** — The app's shared `ObservableObject` view-model. Holds global state (the `users` array, the global game `catalog`, `currentUser`, and a throwaway `guest`) and implements guest browsing, `login()`, `register()` (carries the guest's local work into a new account), `logout()`, session restore across launches, mutual friend add/remove, deep-link routing, and JSON persistence via `persist()`.
- **Theme.swift** — A central enum of adaptive colors (`background`, `card`, `accent`, `onAccent`) that lets the whole app switch between Light and Dark mode while keeping the navy brand accent fixed.

### Views
- **RootView / MainTabView** — App entry; injects the store, builds the four-tab layout (Home, Search, Library, Profile), applies the persisted Light/Dark setting, resets each tab to its root when switched, and handles incoming `gamefolio://` deep links.
- **HomeView** — An App Store–style dashboard of horizontal shelves (Your Playlists, Recently Added, Recommended, Top Rated, Browse by Genre) mixing personal and discovery content; guests see discovery only.
- **SearchView** — Real-time, case-insensitive search across both games and the user's playlists, with a genre filter bar.
- **ProfileView / FriendProfileView / EditProfileView / FindFriendsView** — The user profile (avatar, bio, stat cards, favorite game, playlists/friends, share, settings), a read-only friend profile, profile editing with a photo picker, and the add-friends browser.
- **GameDetailView / GameListView / PlaylistListView** — The full game page (hero artwork + add-to-playlist) and the "See All" list destinations.
- **Settings suite** — SettingsView, AccountSettingsView, NotificationsSettingsView, PreferencesView (Dark/Light toggle), AboutView, ChangeUsernameView, ChangePasswordView.
- **EditPlaylistView / EditGameView** — Rename a playlist; edit a game's details and photo.
- **Reusable components** — AvatarView, GameArtView, AddToPlaylistButton/Sheet, PlaylistRowView, GameRowView, PlaylistShareLink, StatCardView, FavoriteGameCardView, shared across the app for visual and behavioral consistency.

### How It Connects
Every view reads the shared **GamefolioStore** through `@EnvironmentObject`. Brian's views render Emily's **Game**, **User**, and **Playlist** models (e.g. `game.genre.rawValue`, `user.library`, `playlist.games`) and save/load them through Emily's **JSONDataManager** and snapshot structs. The store also powers Emily's Login/SignUp screens and Emma's Library/Create screens.

## Emily Bongiorno

### Structs / Classes
- **Game.swift** — An `ObservableObject` model of a game (title, developer, hours, rating, genre, optional asset name and user photo). `@Published` fields make edits update the UI live.
- **User.swift** — An `ObservableObject` account model (name, username, password, bio, avatar, library, playlists, friends) with library/playlist/friend management and password verification.
- **Playlist.swift** — An `ObservableObject` model for a named, described collection of games.
- **Modifiers.swift (`fontMod`)** — A reusable `ViewModifier` applying the app's Jersey25 font and adaptive text color.
- **PersistenceModels.swift** — `Codable` snapshot structs (GameSnapshot, PlaylistSnapshot, GuestSnapshot, UserSnapshot) that mirror the reference-type models so they can be encoded to / decoded from JSON.
- **JSONDataManager.swift** — A singleton that reads and writes any `Codable` value to a JSON file in the app's Documents directory.

### Views
- **LoginView** — The branded login screen (logo + fields) that authenticates against the store with `store.login()` and dismisses on success.
- **SignUpView** — Account creation that validates input and calls `store.register()`, carrying the guest's local data into the new account.

### How It Connects
LoginView and SignUpView drive Brian's **GamefolioStore** (`login`, `register`, `isLoggedIn`). Emily's **Game / User / Playlist** models are the shared data that every member's views render, and her **JSONDataManager** + snapshots are exactly what Brian's store uses to persist the whole app's state.

## Emma Lopez

### Structs / Classes
- **PlaylistDraft.swift** — An `ObservableObject` that holds the in-progress state for creating a playlist (title, description, the list of games being added, and the current game-entry fields) and the logic to assemble it: `addGame()` validates and appends a new `Game`, `removeGame(_:)` deletes one, `canAddGame` / `canCreate` gate the buttons, and `buildPlaylist()` produces the final `Playlist`. This keeps the creation logic in a dedicated type so `CreatePlaylistView` is just the form.

### Views
- **LibraryView** — Lists the user's playlists with a create (+) button and swipe-to-Delete / Edit, and opens each playlist via navigation. Shows fallback text when empty.
- **PlaylistDetail (`PlaylistDetailView`)** — Shows a playlist's title, description, game count, and its games; editable (Edit button, swipe to remove or edit a game) for the owner and read-only for others.
- **CreateView (`CreatePlaylistView`)** — A full creation form: playlist name and description, per-game title/developer/genre/rating, an optional photo, and a live "Games Added" preview; builds and appends a new `Playlist`.

### How It Connects
Emma's **PlaylistDraft** constructs Emily's **Game** and **Playlist** models, and her **CreatePlaylistView** appends the result onto Emily's **User** (`user.addPlaylist`). Her views display those models and reuse Brian's shared components — **PlaylistRowView**, **GameRowView**, **GameArtView**, **EditPlaylistView**, **EditGameView** — with the **GamefolioStore** handling persistence.

# Prototypes*
Playlist creation:

![Playlist Creation Prototype](images/create_playlist_proto.png)

Playlist screen:

![Playlist Screen Prototype](images/playlist_proto.png)

Profile:

![Profile Prototype](images/profile_proto.png)
