//
//  SearchView.swift
//  project-ebongiorno
//
//  Created by Brian Hlonggul on 6/23/26.
//
//  Searches the global catalog by title and lets the user add a game
//  to their library.
//

import SwiftUI

struct SearchView: View {
    @EnvironmentObject var store: GamefolioStore
    @State private var searchText = ""

    private var results: [Game] {
        if searchText.isEmpty {
            return store.catalog
        }
        return store.catalog.filter {
            $0.title.lowercased().contains(searchText.lowercased())
        }
    }

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(alignment: .leading, spacing: 12) {
                Text("Search")
                    .modifier(fontMod(size: 35))
                    .padding(.horizontal)
                    .padding(.top)

                TextField("Search games", text: $searchText)
                    .modifier(fontMod(size: 18))
                    .padding(10)
                    .background(Color.gray.opacity(0.2))
                    .cornerRadius(8)
                    .padding(.horizontal)

                ScrollView {
                    VStack(spacing: 12) {
                        ForEach(results) { game in
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(game.title)
                                        .modifier(fontMod(size: 20))
                                    Text("by \(game.dev)")
                                        .font(.custom("Jersey25-Regular", size: 14))
                                        .foregroundColor(.gray)
                                }

                                Spacer()

                                Button {
                                    if let user = store.currentUser {
                                        user.addToLibrary(game)
                                        store.currentUser = user   // nudge
                                        store.persistGuest()
                                    }
                                } label: {
                                    Image(systemName: "plus.circle.fill")
                                        .font(.system(size: 26))
                                        .foregroundColor(.white)
                                }
                            }
                            .padding()
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color.gray.opacity(0.2))
                            .cornerRadius(12)
                        }
                    }
                    .padding(.horizontal)
                }

                Spacer()
            }
        }
    }
}

#Preview {
    let store = GamefolioStore()
    store.currentUser = store.users.first
    return SearchView()
        .environmentObject(store)
}
