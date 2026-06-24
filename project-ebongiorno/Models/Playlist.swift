//
//  Playlist.swift
//  
//
//  Created by Emily Bongiorno on 6/21/26.
//
import Foundation
import SwiftUI
import Combine

class Playlist: ObservableObject, Identifiable {
    let id: UUID
    @Published var title: String
    @Published var description: String
    @Published var games: [Game]

    init(id: UUID = UUID(), title: String, description: String = "", games: [Game] = []) {
        self.id = id
        self.title = title
        self.description = description
        self.games = games
    }
}
