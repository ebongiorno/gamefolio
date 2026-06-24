//
//  EditGameView.swift
//  project-ebongiorno
//
//  Created by Brian Hlonggul on 6/24/26.
//
//  Sheet to edit a game's details (title, developer, genre, rating, hours).
//  Reached from a playlist's "Edit" action on a game.
//

import SwiftUI
import PhotosUI

struct EditGameView: View {
    @EnvironmentObject var store: GamefolioStore
    @ObservedObject var game: Game
    @Environment(\.dismiss) private var dismiss

    @State private var title: String
    @State private var dev: String
    @State private var genre: Genre
    @State private var rating: Int
    @State private var hours: String
    @State private var imageData: Data?
    @State private var photoItem: PhotosPickerItem?

    private let navy = Theme.accent

    init(game: Game) {
        self.game = game
        _title = State(initialValue: game.title)
        _dev = State(initialValue: game.dev)
        _genre = State(initialValue: game.genre)
        _rating = State(initialValue: game.rating)
        _hours = State(initialValue: String(format: "%.0f", game.hours))
        _imageData = State(initialValue: game.imageData)
    }

    private var canSave: Bool {
        !title.trimmingCharacters(in: .whitespaces).isEmpty
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Theme.background.ignoresSafeArea()

                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        // Image
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Image")
                                .modifier(fontMod(size: 20))

                            Group {
                                if let data = imageData, let ui = UIImage(data: data) {
                                    Image(uiImage: ui)
                                        .resizable()
                                        .scaledToFill()
                                } else {
                                    GameArtView(game: game)
                                }
                            }
                            .frame(height: 150)
                            .frame(maxWidth: .infinity)
                            .clipShape(RoundedRectangle(cornerRadius: 10))

                            HStack(spacing: 12) {
                                PhotosPicker(selection: $photoItem, matching: .images) {
                                    Text(imageData == nil ? "Add Photo" : "Change Photo")
                                        .font(.custom("Jersey25-Regular", size: 18))
                                        .padding(.horizontal, 18)
                                        .padding(.vertical, 8)
                                        .background(Capsule().fill(navy))
                                        .foregroundColor(.white)
                                }
                                if imageData != nil {
                                    Button("Remove") {
                                        imageData = nil
                                        photoItem = nil
                                    }
                                    .font(.custom("Jersey25-Regular", size: 18))
                                    .foregroundColor(.red)
                                }
                            }
                        }

                        field(label: "Title", text: $title)
                        field(label: "Developer", text: $dev)

                        VStack(alignment: .leading, spacing: 8) {
                            Text("Genre")
                                .modifier(fontMod(size: 20))
                            Picker("Genre", selection: $genre) {
                                ForEach(Genre.allCases) { g in
                                    Text(g.rawValue).tag(g)
                                }
                            }
                            .pickerStyle(.menu)
                            .tint(.primary)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(8)
                            .background(Color.gray.opacity(0.2))
                            .cornerRadius(8)
                        }

                        VStack(alignment: .leading, spacing: 8) {
                            Text("Rating")
                                .modifier(fontMod(size: 20))
                            Picker("Rating", selection: $rating) {
                                ForEach(0..<6) { n in
                                    Text("\(n) ★").tag(n)
                                }
                            }
                            .pickerStyle(.menu)
                            .tint(.primary)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(8)
                            .background(Color.gray.opacity(0.2))
                            .cornerRadius(8)
                        }

                        VStack(alignment: .leading, spacing: 8) {
                            Text("Hours Played")
                                .modifier(fontMod(size: 20))
                            TextField("", text: $hours)
                                .keyboardType(.numberPad)
                                .padding()
                                .background(Color.gray.opacity(0.2))
                                .cornerRadius(8)
                                .foregroundStyle(Color.primary)
                        }

                        Spacer()
                    }
                    .padding()
                }
            }
            .navigationTitle("Edit Game")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(Theme.background, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") { dismiss() }
                        .foregroundColor(.primary)
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Save") {
                        game.title = title.trimmingCharacters(in: .whitespaces)
                        game.dev = dev.trimmingCharacters(in: .whitespaces)
                        game.genre = genre
                        game.rating = rating
                        game.hours = Double(hours) ?? game.hours
                        game.imageData = imageData
                        store.persist()
                        dismiss()
                    }
                    .foregroundColor(.primary)
                    .disabled(!canSave)
                }
            }
            .task(id: photoItem) {
                if let item = photoItem,
                   let data = try? await item.loadTransferable(type: Data.self) {
                    imageData = data
                }
            }
        }
    }

    private func field(label: String, text: Binding<String>) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(label)
                .modifier(fontMod(size: 20))
            TextField("", text: text)
                .padding()
                .background(Color.gray.opacity(0.2))
                .cornerRadius(8)
                .foregroundStyle(Color.primary)
        }
    }
}

#Preview {
    let store = GamefolioStore()
    return EditGameView(game: store.catalog[0])
        .environmentObject(store)
}
