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

    // Opaque (so it never flashes a different color mid-transition) but using
    // the system background, which adapts to Light/Dark automatically.
    init() {
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
    }

    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house")
                }

            SearchView()
                .tabItem {
                    Label("Search", systemImage: "magnifyingglass")
                }

            if let user = store.currentUser {
                LibraryView(user: user)
                    .tabItem {
                        Label("Library", systemImage: "books.vertical")
                    }
            }

            ProfileView()
                .tabItem {
                    Label("Profile", systemImage: "person")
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
