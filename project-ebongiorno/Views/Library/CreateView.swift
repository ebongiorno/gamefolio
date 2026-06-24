//
//  CreateView.swift
//  project-ebongiorno
//
//  Created by Emma Lopez on 6/22/26.
//

import SwiftUI
import PhotosUI

struct CreatePlaylistView: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var user: User
    // Creation state + logic lives in the draft; this view is just the form.
    @StateObject private var draft = PlaylistDraft()
    @State private var gamePhotoItem: PhotosPickerItem?

    var body: some View {
        ZStack {
            Theme.background.ignoresSafeArea()

            VStack(alignment: .leading, spacing: 20) {

                Text("Create Playlist")
                    .font(.custom("Jersey25-Regular", size: 35))
                    .font(.largeTitle)
                    .bold()

                // playlist name
                HStack {
                    Text("Name: ")
                    TextField("Name", text: $draft.title)
                        .padding(8)
                        .background(Color.gray.opacity(0.2))
                        .cornerRadius(8)
                        .foregroundColor(.primary)
                }.font(.custom("Jersey25-Regular", size: 18))

                // playlist description
                HStack {
                    Text("Description: ")
                    TextField("Description", text: $draft.description)
                        .padding(8)
                        .background(Color.gray.opacity(0.2))
                        .cornerRadius(8)
                        .foregroundColor(.primary)
                }.font(.custom("Jersey25-Regular", size: 18))

                // add game section
                Text("Add a Game: ")
                    .font(.custom("Jersey25-Regular", size: 18))

                HStack {
                    TextField("Game Title", text: $draft.gameTitle)
                        .font(.custom("Jersey25-Regular", size: 18))
                        .padding(8)
                        .background(Color.gray.opacity(0.2))
                        .cornerRadius(8)
                        .foregroundColor(.primary)

                    TextField("Developer", text: $draft.gameDev)
                        .font(.custom("Jersey25-Regular", size: 18))
                        .padding(8)
                        .background(Color.gray.opacity(0.2))
                        .cornerRadius(8)
                        .foregroundColor(.primary)
                }

                // game genre
                HStack {
                    Text("Genre: ")
                    Picker("Genre", selection: $draft.gameGenre) {
                        ForEach(Genre.allCases) { genre in
                            Text(genre.rawValue).tag(genre)
                        }
                    }
                    .pickerStyle(.menu)
                    .tint(.primary)
                    Spacer()
                }.font(.custom("Jersey25-Regular", size: 18))

                // game image (optional)
                HStack(spacing: 12) {
                    PhotosPicker(selection: $gamePhotoItem, matching: .images) {
                        HStack {
                            Image(systemName: "photo")
                            Text(draft.gameImageData == nil ? "Add Image" : "Change Image")
                        }
                        .font(.custom("Jersey25-Regular", size: 18))
                        .foregroundColor(.primary)
                    }
                    if let data = draft.gameImageData, let ui = UIImage(data: data) {
                        Image(uiImage: ui)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 40, height: 40)
                            .clipShape(RoundedRectangle(cornerRadius: 6))
                    }
                    Spacer()
                }

                HStack {
                    Picker("Rating", selection: $draft.gameRating) {
                        ForEach(0..<6) { number in
                            HStack {
                                Text("\(number)")
                                Image(systemName: "star.fill")
                                    .tint(.yellow)
                            }.tag(number)
                        }
                    }.tint(.primary)
                    .pickerStyle(.menu)
                    .frame(width: 250)
                    .foregroundColor(.primary)

                    Button("+") {
                        draft.addGame()
                        gamePhotoItem = nil
                    }
                    .padding(.horizontal)
                    .disabled(!draft.canAddGame)
                }

                // show games added
                Text("Games Added:")
                    .font(.custom("Jersey25-Regular", size: 27))

                List {
                    ForEach(draft.games) { game in
                        HStack(spacing: 10) {
                            GameArtView(game: game)
                                .frame(width: 44, height: 44)
                                .clipShape(RoundedRectangle(cornerRadius: 6))
                            VStack(alignment: .leading) {
                                Text(game.title)
                                    .font(.custom("Jersey25-Regular", size: 18))
                                Text("by \(game.dev)")
                                    .font(.caption)
                                    .foregroundStyle(Color(red: 0.83, green: 0.83, blue: 0.83))
                                Text(game.genre.rawValue)
                                    .font(.caption)
                                    .foregroundStyle(Color(red: 0.83, green: 0.83, blue: 0.83))
                                HStack(spacing: 2) {
                                    ForEach(0..<game.rating, id: \.self) { _ in
                                        Image(systemName: "star.fill")
                                            .foregroundColor(.yellow)
                                            .font(.caption)
                                    }
                                }
                            }
                        }.listRowBackground(Color.gray.opacity(0.5))
                    }
                    .onDelete { offsets in
                        draft.games.remove(atOffsets: offsets)
                    }
                }.foregroundColor(.primary)
                    .scrollContentBackground(.hidden)
                    .background(Color.gray.opacity(0.2))
                    .clipShape(RoundedRectangle(cornerRadius: 8))

                Spacer()

                // buttons
                HStack{
                    Button("Cancel") {
                        dismiss()
                    }.font(.custom("Jersey25-Regular", size: 18))
                        .padding(8)
                        .background(Color.gray.opacity(0.2))
                        .cornerRadius(8)
                        .foregroundColor(.primary)


                    Spacer()

                    Button("Create Playlist") {
                        user.addPlaylist(draft.buildPlaylist())
                        dismiss()
                    }.font(.custom("Jersey25-Regular", size: 18))
                        .padding(8)
                        .background(Color.gray.opacity(0.2))
                        .cornerRadius(8)
                        .foregroundColor(.primary)
                        .disabled(!draft.canCreate)
                }
            }.padding()
                .foregroundColor(.primary)
        }
        .task(id: gamePhotoItem) {
            if let item = gamePhotoItem,
               let data = try? await item.loadTransferable(type: Data.self) {
                draft.gameImageData = data
            }
        }
    }
}

#Preview {
    CreatePlaylistView(user: User(name: "Test", username: "test", password: "123"))
}
