//
//  AddToLibraryButton.swift
//  project-ebongiorno
//
//  Created by Brian Hlonggul on 6/23/26.
//
//  Shared add-to-library control: shows a + to add, a checkmark once owned,
//  and prompts a guest to log in. Used by Home shelves and the See All lists.
//

import SwiftUI

struct AddToLibraryButton: View {
    @EnvironmentObject var store: GamefolioStore
    let game: Game
    @State private var showingLogin = false

    private var isOwned: Bool {
        store.currentUser?.library.contains { $0.id == game.id } ?? false
    }

    var body: some View {
        Group {
            if store.isLoggedIn && isOwned {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundColor(.green)
            } else {
                Button {
                    add()
                } label: {
                    Image(systemName: "plus.circle.fill")
                        .foregroundColor(.white)
                }
                .buttonStyle(.plain)
            }
        }
        .sheet(isPresented: $showingLogin) {
            LoginView()
                .environmentObject(store)
        }
    }

    private func add() {
        guard store.isLoggedIn, let user = store.currentUser else {
            showingLogin = true
            return
        }
        user.addToLibrary(game)
        // Views observe the store, not the User, so nudge the store's publisher
        // so the control flips to a checkmark and shelves refresh.
        store.currentUser = user
    }
}

#Preview {
    let store = GamefolioStore()
    store.currentUser = store.users.first
    return AddToLibraryButton(game: store.catalog.last!)
        .environmentObject(store)
        .padding()
        .background(Color.black)
}
