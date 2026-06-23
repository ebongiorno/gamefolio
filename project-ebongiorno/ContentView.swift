//
//  ContentView.swift
//  
//
//  Created by Emily Bongiorno on 6/20/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        ZStack(alignment: .bottom) {
            
            // Main background
            Color.black
                .ignoresSafeArea()
            
            TabView {
                HomeView()
                    .tabItem {
                        Label("Home", systemImage: "house")
                    }

                SearchView()
                    .tabItem {
                        Label("Search", systemImage: "magnifyingglass")
                    }

                LibraryView()
                    .tabItem {
                        Label("Library", systemImage: "books.vertical")
                    }

                LoginView()
                    .tabItem {
                        Label("Login", systemImage: "arrow.uturn.backward.circle")
                    }
                //Switch to this after loging in
                /*ProfileView()
                    .tabItem {
                        Label("Profile", systemImage: "person")
                    }*/
            }
        }
    }
}

struct HomeView: View {
    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea()

            Text("Home")
                .foregroundColor(.white)
        }
    }
}

struct SearchView: View {
    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea()

            Text("Search")
                .foregroundColor(.white)
        }
    }
}

struct LibraryView: View {
    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea()

            Text("Library")
                .foregroundColor(.white)
        }
    }
}

struct LoginView: View {
    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea()

            Text("Login")
                .foregroundColor(.white)
        }
    }
}

struct ProfileView: View {
    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea()

            Text("Profile")
                .foregroundColor(.white)
        }
    }
}


#Preview {
    ContentView()
}
