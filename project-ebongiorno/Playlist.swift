//
//  Playlist.swift
//  
//
//  Created by Emily Bongiorno on 6/21/26.
//
import Foundation
import SwiftUI
import Combine

class Playlist: Identifiable {
    let id = UUID()
    var title: String
    var games: [Game]
    
    init(title: String, games: [Game] = []) {
        self.title = title
        self.games = games
    }
}
