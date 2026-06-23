//
//  CreateView.swift
//  project-ebongiorno
//
//  Created by Emma Lopez on 6/22/26.
//

import SwiftUI

struct CreatePlaylistView: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var user: User
    // using dismiss, like a back button to library
    
    @State var playlistTitle: String = ""
    @State var playlistDescription: String = ""
    @State var gameTitleInput: String = ""
    @State var gameDevInput: String = ""
    @State var gamesAdded: [Game] = []
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 20) {
                
                Text("Create Playlist")
                    .font(.largeTitle)
                    .bold()
                
                // playlist name
                HStack {
                    Text("Name: ")
                    TextField("Name", text: $playlistTitle)
                        .padding(8)
                        .background(Color.gray.opacity(0.2))
                        .cornerRadius(8)
                        .foregroundColor(.white)
                }
                
                // playlist description
                HStack {
                    Text("Description: ")
                    TextField("Description", text: $playlistDescription)
                        .padding(8)
                        .background(Color.gray.opacity(0.2))
                        .cornerRadius(8)
                        .foregroundColor(.white)
                }
                
                // add game section
                Text("Add a Game: ")
                    .font(.headline)
                
                HStack {
                    TextField("Game Title", text: $gameTitleInput)
                        .padding(8)
                        .background(Color.gray.opacity(0.2))
                        .cornerRadius(8)
                        .foregroundColor(.white)
                    
                    TextField("Developer", text: $gameDevInput)
                        .padding(8)
                        .background(Color.gray.opacity(0.2))
                        .cornerRadius(8)
                        .foregroundColor(.white)
                    
                    Button("+") {
                        if !gameTitleInput.isEmpty && !gameDevInput.isEmpty {
                            let newGame = Game(gameTitleInput, by: gameDevInput)
                            gamesAdded.append(newGame)
                            gameTitleInput = ""
                            gameDevInput = ""
                        }
                    }.padding(.horizontal)
                }
                
                // show games added
                Text("Games Added:")
                    .font(.headline)
                
                List(gamesAdded, id: \.title) { game in
                    VStack(alignment: .leading) {
                        Text(game.title)
                        Text("by \(game.dev)")
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                }.foregroundColor(.black)
                
                Spacer()
                
                // buttons
                HStack{
                    Button("Cancel") {
                        dismiss()
                    }.padding()
                    
                    Spacer()
                    
                    Button("Create Playlist") {
                        let newPlaylist = Playlist(title: playlistTitle, games: gamesAdded)
                        user.addPlaylist(newPlaylist)
                        dismiss()
                    }.padding()
                }
            }.padding()
                .foregroundColor(.white)
        }
    }
}

#Preview {
    CreatePlaylistView(user: User(name: "Test", username: "test", password: "123"))
}
