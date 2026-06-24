//
//  GameDetailView.swift
//  project-ebongiorno
//
//  Created by Brian Hlonggul on 6/23/26.
//
//  Full game page: hero artwork at the top, then details and an
//  add-to-playlist action.
//

import SwiftUI

struct GameDetailView: View {
    @EnvironmentObject var store: GamefolioStore
    let game: Game

    @State private var showingPicker = false
    @State private var showingLogin = false

    private let navy = Color(red: 0.02, green: 0.09, blue: 0.33)

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Hero
                    GameArtView(game: game)
                        .frame(maxWidth: .infinity)
                        .frame(height: 240)
                        .overlay(
                            LinearGradient(
                                colors: [.clear, .black.opacity(0.75)],
                                startPoint: .center, endPoint: .bottom
                            )
                        )
                        .overlay(alignment: .bottomLeading) {
                            Text(game.title)
                                .modifier(fontMod(size: 34))
                                .shadow(radius: 4)
                                .padding()
                        }
                        .clipped()

                    // Details
                    VStack(alignment: .leading, spacing: 14) {
                        detailRow("Developer", game.dev)
                        detailRow("Genre", game.genre.rawValue)

                        HStack {
                            Text("Rating")
                                .foregroundColor(.gray)
                            Spacer()
                            HStack(spacing: 2) {
                                ForEach(0..<max(game.rating, 0), id: \.self) { _ in
                                    Image(systemName: "star.fill")
                                        .foregroundColor(.yellow)
                                        .font(.caption)
                                }
                            }
                        }
                        .font(.custom("Jersey25-Regular", size: 18))

                        detailRow("Hours Played", String(format: "%.0f", game.hours))

                        Button {
                            if store.isLoggedIn { showingPicker = true }
                            else { showingLogin = true }
                        } label: {
                            Text("Add to Playlist")
                                .modifier(fontMod(size: 20))
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 12)
                                .background(Capsule().fill(navy))
                        }
                        .foregroundColor(.white)
                        .padding(.top, 8)
                    }
                    .padding(.horizontal)

                    Spacer(minLength: 20)
                }
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(.black, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbarColorScheme(.dark, for: .navigationBar)
        .sheet(isPresented: $showingPicker) {
            AddToPlaylistSheet(game: game)
                .environmentObject(store)
        }
        .sheet(isPresented: $showingLogin) {
            LoginView()
                .environmentObject(store)
        }
    }

    private func detailRow(_ label: String, _ value: String) -> some View {
        HStack {
            Text(label)
                .foregroundColor(.gray)
            Spacer()
            Text(value)
                .foregroundColor(.white)
        }
        .font(.custom("Jersey25-Regular", size: 18))
    }
}

#Preview {
    let store = GamefolioStore()
    store.currentUser = store.users.first
    return NavigationStack {
        GameDetailView(game: store.catalog[0])
    }
    .environmentObject(store)
}
