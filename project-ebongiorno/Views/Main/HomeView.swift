//
//  HomeView.swift
//  project-ebongiorno
//
//  Created by Brian Hlonggul on 6/23/26.
//
//  Landing screen: greets the user and shows their recent library games.
//

import SwiftUI

struct HomeView: View {
    @EnvironmentObject var store: GamefolioStore

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(alignment: .leading, spacing: 16) {
                Text("Welcome\(greetingName)")
                    .modifier(fontMod(size: 35))
                    .padding(.horizontal)
                    .padding(.top)

                Text("Your Recent Games")
                    .font(.custom("Jersey25-Regular", size: 22))
                    .foregroundColor(.gray)
                    .padding(.horizontal)

                let games = store.currentUser?.library ?? []
                if games.isEmpty {
                    Text("No games in your library yet. Add some from Search!")
                        .font(.custom("Jersey25-Regular", size: 16))
                        .foregroundColor(.gray)
                        .padding()
                } else {
                    ScrollView {
                        VStack(spacing: 12) {
                            ForEach(games) { game in
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(game.title)
                                        .modifier(fontMod(size: 20))
                                    Text("by \(game.dev)")
                                        .font(.custom("Jersey25-Regular", size: 14))
                                        .foregroundColor(.gray)
                                    Text(game.genre.rawValue)
                                        .font(.custom("Jersey25-Regular", size: 14))
                                        .foregroundColor(.gray)
                                }
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding()
                                .background(Color.gray.opacity(0.2))
                                .cornerRadius(12)
                            }
                        }
                        .padding(.horizontal)
                    }
                }

                Spacer()
            }
        }
    }

    private var greetingName: String {
        if let name = store.currentUser?.name, !name.isEmpty {
            return ", \(name)"
        }
        return ""
    }
}

#Preview {
    let store = GamefolioStore()
    store.currentUser = store.users.first
    return HomeView()
        .environmentObject(store)
}
