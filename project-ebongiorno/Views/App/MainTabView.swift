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

    // Force an opaque black tab bar so it never flashes the system (light)
    // background while switching tabs.
    init() {
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = .black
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
