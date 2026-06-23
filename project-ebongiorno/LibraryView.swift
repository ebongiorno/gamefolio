//
//  LibraryView.swift
//  project-ebongiorno
//
//  Created by Emma Lopez on 6/22/26.
//

import SwiftUI

struct LibraryView: View {
    @ObservedObject var user: User
    @State var showingCreate = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()
                
                VStack(alignment: .leading) {
                    //header
                    HStack {
                        Text("Your Playlists")
                            .font(.custom("Jersey25-Regular", size: 35))
                            .font(.largeTitle)
                            .bold()
                            .foregroundColor(.white)
                        
                        Spacer()
                        
                        // create button
                        Button {
                            showingCreate = true
                        } label: {
                            Image(systemName: "plus.circle.fill")
                                .font(.system(size: 28))
                                .foregroundColor(.white)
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
                    } else {
                        List {
                            ForEach(user.playlists) { playlist in
                                VStack(alignment: .leading) {
                                    Text(playlist.title)
                                        .font(.headline)
                                    Text("\(playlist.games.count) games")
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                }
                                .padding(.vertical, 4)
                            }
                            .listRowBackground(Color.black)
                        }
                        .scrollContentBackground(.hidden)
                    }
                    Spacer()
                }
            }
            .sheet(isPresented: $showingCreate) {
                CreatePlaylistView(user: user)
            }
        }
    }
}


#Preview {
    LibraryView(user: User(name: "Test", username: "test", password: "123"))
}
