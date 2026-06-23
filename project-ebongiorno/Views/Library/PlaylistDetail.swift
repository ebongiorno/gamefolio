//
//  PlaylistDetail.swift
//  project-ebongiorno
//
//  Created by Emma Lopez on 6/22/26.
//

import SwiftUI

struct PlaylistDetailView: View {
    let playlist: Playlist
    // only need to view playlist details, not edit
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 20) {
                Text(playlist.title)
                    .font(.custom("Jersey25-Regular", size: 35))
                    .bold()
                    .foregroundColor(.white)
                
                Text(playlist.description)
                    .font(.custom("Jersey25-Regular", size: 20))
                    .foregroundColor(.white.opacity(0.9))
                
                Text("\(playlist.games.count) games")
                    .font(.custom("Jersey25-Regular", size: 16))
                    .foregroundColor(.gray)
                
                Divider().background(Color.white)
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 12) {
                        // loops through game array by id
                        ForEach(playlist.games) { game in
                            VStack(alignment: .leading) {
                                Text(game.title)
                                    .foregroundColor(.white)
                                Text("by \(game.dev)")
                                    .font(.caption)
                                    .foregroundColor(.gray)

                                Text(game.genre.rawValue)
                                    .font(.caption)
                                    .foregroundColor(.gray)

                                HStack(spacing: 2) {
                                    ForEach(0..<game.rating, id: \.self) { _ in
                                        Image(systemName: "star.fill")
                                            .foregroundColor(.yellow)
                                            .font(.caption)
                                    }
                                }
                            }.font(.custom("Jersey25-Regular", size: 18))
                                .padding()
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .background(Color.gray.opacity(0.2))
                                .cornerRadius(10)
                        }
                    }
                }
                Spacer()
            }
            .padding()
        }
    }
}


#Preview {
    PlaylistDetailView(playlist: Playlist(title: "Favorites", description: "My favorite games :))", games: [Game("Halo", by: "Bungie", rating: 5), Game("Counter-Strike 2", by: "Valve", rating: 3)])
    )
}
