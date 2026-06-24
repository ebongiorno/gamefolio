//
//  Genre.swift
//  project-ebongiorno
//
//  Created by Brian Hlonggul on 6/23/26.
//
//  The set of genres a Game can be categorized under.
//

import Foundation

enum Genre: String, CaseIterable, Identifiable, Codable {
    case action = "Action"
    case adventure = "Adventure"
    case rpg = "RPG"
    case platformer = "Platformer"
    case puzzle = "Puzzle"
    case strategy = "Strategy"
    case simulation = "Simulation"
    case indie = "Indie"
    case other = "Other"

    var id: String { rawValue }
}
