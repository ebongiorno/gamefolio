//
//  EditPlaylistView.swift
//  project-ebongiorno
//
//  Created by Brian Hlonggul on 6/24/26.
//
//  Sheet to rename a playlist (title + description). Reached from the Library
//  swipe "Edit" action.
//

import SwiftUI

struct EditPlaylistView: View {
    @EnvironmentObject var store: GamefolioStore
    @ObservedObject var playlist: Playlist
    @Environment(\.dismiss) private var dismiss

    @State private var title: String
    @State private var description: String

    private let navy = Theme.accent

    init(playlist: Playlist) {
        self.playlist = playlist
        _title = State(initialValue: playlist.title)
        _description = State(initialValue: playlist.description)
    }

    private var canSave: Bool {
        !title.trimmingCharacters(in: .whitespaces).isEmpty
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Theme.background.ignoresSafeArea()

                VStack(alignment: .leading, spacing: 20) {
                    field(label: "Name", text: $title)

                    VStack(alignment: .leading, spacing: 8) {
                        Text("Description")
                            .modifier(fontMod(size: 20))
                        TextField("", text: $description, axis: .vertical)
                            .lineLimit(3, reservesSpace: true)
                            .padding()
                            .background(Color.gray.opacity(0.2))
                            .cornerRadius(8)
                            .foregroundStyle(Color.primary)
                    }

                    Spacer()
                }
                .padding()
            }
            .navigationTitle("Edit Playlist")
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
                        playlist.title = title.trimmingCharacters(in: .whitespaces)
                        playlist.description = description
                        store.persist()
                        dismiss()
                    }
                    .foregroundColor(.primary)
                    .disabled(!canSave)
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
    EditPlaylistView(playlist: Playlist(title: "Cozy nights", description: "Relaxing picks"))
        .environmentObject(GamefolioStore())
}
