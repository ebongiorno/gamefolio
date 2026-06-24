//
//  AddToPlaylistButton.swift
//  project-ebongiorno
//
//  Created by Brian Hlonggul on 6/23/26.
//
//  The "+" on a game card/row: opens the add-to-playlist sheet, or prompts a
//  guest to log in first. Used by Home shelves and the See All lists.
//

import SwiftUI

struct AddToPlaylistButton: View {
    @EnvironmentObject var store: GamefolioStore
    let game: Game
    @State private var showingPicker = false
    @State private var showingLogin = false

    var body: some View {
        Button {
            if store.isLoggedIn {
                showingPicker = true
            } else {
                showingLogin = true
            }
        } label: {
            Image(systemName: "plus.circle.fill")
                .font(.system(size: 24))
                .foregroundColor(.white)
                .shadow(radius: 2)
        }
        .buttonStyle(.plain)
        .sheet(isPresented: $showingPicker) {
            AddToPlaylistSheet(game: game)
                .environmentObject(store)
        }
        .sheet(isPresented: $showingLogin) {
            LoginView()
                .environmentObject(store)
        }
    }
}

#Preview {
    let store = GamefolioStore()
    store.currentUser = store.users.first
    return AddToPlaylistButton(game: store.catalog.last!)
        .environmentObject(store)
        .padding()
        .background(Color.black)
}
