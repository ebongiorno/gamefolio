//
//  Game.swift
//  project-ebongiorno
//
//  Created by Emily Bongiorno on 6/22/26.
//

import Foundation
import SwiftUI
import Combine

class Game: ObservableObject, Identifiable {
    let id: UUID
    @Published var title: String
    @Published var dev: String //developer and/or publisher
    @Published var hours: Double
    @Published var rating: Int
    @Published var genre: Genre
    var imageName: String?  // asset-catalog name; nil → placeholder art

    init(id: UUID = UUID(), _ title: String, by dev: String, hours: Double = 0.0, rating: Int = 0, genre: Genre = .other, imageName: String? = nil) {
        self.id = id
        self.title = title
        self.dev = dev
        self.hours = hours
        self.rating = rating
        self.genre = genre
        self.imageName = imageName
    }
}
