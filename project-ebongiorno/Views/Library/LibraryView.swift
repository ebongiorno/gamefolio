//
//  LibraryView.swift
//  project-ebongiorno
//
//  Created by Emma Lopez on 6/22/26.
//

import SwiftUI

struct LibraryView: View {
    @EnvironmentObject var store: GamefolioStore
    @ObservedObject var user: User
    @State var showingCreate = false
    @State private var editingPlaylist: Playlist?
    @State private var path: [UUID] = []

    var body: some View {
        NavigationStack(path: $path) {
            ZStack {
                Theme.background.ignoresSafeArea()

                VStack(alignment: .leading) {
                    //header
                    HStack {
                        Text("Your Playlists")
                            .font(.custom("Jersey25-Regular", size: 35))
                            .bold()
                            .foregroundColor(.primary)

                        Spacer()

                        // create button
                        Button {
                            showingCreate = true
                        } label: {
                            Image(systemName: "plus.circle.fill")
                                .font(.system(size: 28))
                                .foregroundColor(.primary)
                        }
                    }
                    .padding(.horizontal)
                    .padding(.top)

                    //playlist list
                    if user.playlists.isEmpty {
                        Text("No playlists yet. Tap + to create one!")
                            .font(.custom("Jersey25-Regular", size: 16))
                            .foregroundColor(.gray)
                            .padding()
                        Spacer()
                    } else {
                        // Swipe a row to Delete or Edit (rename).
                        List {
                            ForEach(user.playlists) { playlist in
                                PlaylistRowView(playlist: playlist, editable: true)
                                    .listRowBackground(Color.clear)
                                    .listRowSeparator(.hidden)
                                    .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
                                    .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                                        Button(role: .destructive) {
                                            delete(playlist)
                                        } label: {
                                            Label("Delete", systemImage: "trash")
                                        }
                                        Button {
                                            editingPlaylist = playlist
                                        } label: {
                                            Label("Edit", systemImage: "pencil")
                                        }
                                        .tint(.blue)
                                    }
                            }
                            .onDelete(perform: deleteAt)
                        }
                        .listStyle(.plain)
                        .scrollContentBackground(.hidden)
                    }
                }
            }
            .sheet(isPresented: $showingCreate) {
                CreatePlaylistView(user: user)
            }
            .sheet(item: $editingPlaylist) { playlist in
                EditPlaylistView(playlist: playlist)
                    .environmentObject(store)
            }
            .navigationDestination(for: UUID.self) { id in
                if let playlist = user.playlists.first(where: { $0.id == id }) {
                    PlaylistDetailView(playlist: playlist, editable: true)
                }
            }
        }
        .onChange(of: store.deepLinkPlaylistID) { id in
            // Opened via a gamefolio://playlist/<id> link — push it.
            guard let id, user.playlists.contains(where: { $0.id == id }) else { return }
            path = [id]
            store.deepLinkPlaylistID = nil
        }
    }

    private func delete(_ playlist: Playlist) {
        user.playlists.removeAll { $0.id == playlist.id }
        store.persist()
    }

    private func deleteAt(_ offsets: IndexSet) {
        user.playlists.remove(atOffsets: offsets)
        store.persist()
    }
}

#Preview {
    let store = GamefolioStore()
    let user = store.users.first!
    return LibraryView(user: user)
        .environmentObject(store)
}
