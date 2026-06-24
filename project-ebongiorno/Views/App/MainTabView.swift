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
                .tabItem {
                    Label("Home", systemImage: "house")
                }
                .tag(0)

            SearchView()
                .tabItem {
                    Label("Search", systemImage: "magnifyingglass")
                }
                .tag(1)

            if let user = store.currentUser {
                LibraryView(user: user)
                    .tabItem {
                        Label("Library", systemImage: "books.vertical")
                    }
                    .tag(libraryTab)
            }

            ProfileView()
                .tabItem {
                    Label("Profile", systemImage: "person")
                }
                .tag(3)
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
