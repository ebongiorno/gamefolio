//
//  FavoriteGameCardView.swift
//  project-ebongiorno
//
//  Created by Brian Hlonggul on 6/24/26.
//
//  The "Favorite Game" highlight card shared by the user's profile and a
//  friend's profile.
//

import SwiftUI

struct FavoriteGameCardView: View {
    @ObservedObject var game: Game

    var body: some View {
        NavigationLink(destination: GameDetailView(game: game)) {
            VStack(alignment: .leading, spacing: 6) {
                Text("Favorite Game")
                    .font(.custom("Jersey25-Regular", size: 16))
                    .foregroundColor(.gray)

                HStack(alignment: .center, spacing: 12) {
                    GameArtView(game: game)
                        .frame(width: 64, height: 64)
                        .clipShape(RoundedRectangle(cornerRadius: 8))

                    VStack(alignment: .leading, spacing: 2) {
                        Text(game.title)
                            .font(.custom("Jersey25-Regular", size: 22))
                            .foregroundColor(.white)   // on navy accent
                        Text("by \(game.dev)")
                            .font(.custom("Jersey25-Regular", size: 14))
                            .foregroundColor(.gray)
                        Text(game.genre.rawValue)
                            .font(.custom("Jersey25-Regular", size: 14))
                            .foregroundColor(.gray)
                    }
                    Spacer()
                    HStack(spacing: 2) {
                        ForEach(0..<game.rating, id: \.self) { _ in
                            Image(systemName: "star.fill")
                                .foregroundColor(.yellow)
                                .font(.caption)
                        }
                    }
                }
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Theme.accent)
            .cornerRadius(12)
        }
        .buttonStyle(.plain)
    }
}
