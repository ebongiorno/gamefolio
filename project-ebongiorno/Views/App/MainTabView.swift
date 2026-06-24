//
//  MainTabView.swift
//  project-ebongiorno
//
//  Created by Brian Hlonggul on 6/23/26.
//
//  The signed-in tab bar: Home, Search, Library, Profile.
//

import SwiftUI

struct MainTabView: View {
    @EnvironmentObject var store: GamefolioStore
    @State private var selectedTab = 0
    @State private var previousTab = 0
    // Per-tab reset token: bumping it rebuilds that tab at its root screen.
    @State private var gen = [0, 0, 0, 0]

    private let libraryTab = 2

    // Opaque (so it never flashes a different color mid-transition) but using
    // the system background, which adapts to Light/Dark automatically.
    init() {
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
    }

    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView()
                .id(gen[0])
                .tabItem {
                    Label("Home", systemImage: "house")
                }
                .tag(0)

            SearchView()
                .id(gen[1])
                .tabItem {
                    Label("Search", systemImage: "magnifyingglass")
                }
                .tag(1)

            if let user = store.currentUser {
                LibraryView(user: user)
                    .id(gen[libraryTab])
                    .tabItem {
                        Label("Library", systemImage: "books.vertical")
                    }
                    .tag(libraryTab)
            }

            ProfileView()
                .id(gen[3])
                .tabItem {
                    Label("Profile", systemImage: "person")
                }
                .tag(3)
        }
        .onChange(of: selectedTab) { newTab in
            // Leaving a tab resets it to its base screen, so returning to it
            // doesn't land back on a pushed detail view.
            if previousTab != newTab {
                gen[previousTab] += 1
                previousTab = newTab
            }
        }
        .onChange(of: store.deepLinkPlaylistID) { id in
            // A deep link to one of your playlists jumps to the Library tab,
            // where LibraryView pushes the playlist.
            if let id, store.myPlaylist(id) != nil {
                selectedTab = libraryTab
            }
        }
    }
}

#Preview {
    let store = GamefolioStore()
    store.currentUser = store.users.first
    return MainTabView()
        .environmentObject(store)
}
