
+24
Lines changed: 24 additions & 0 deletions
Original file line number	Diff line number	Diff line change
@@ -0,0 +1,24 @@
//
//  Game.swift
//  project-ebongiorno
//
//  Created by Emily Bongiorno on 6/22/26.
//
import Foundation
import SwiftUI
import Combine
class Game: ObservableObject{
    var title: String
    var dev: String //developer and/or publisher
    @Published var hours: Double
    @Published var rating: Int
    
    init(_ title: String, by dev: String, hours: Double = 0.0, rating: Int = 0) {
        self.title = title
        self.dev = dev
        self.hours = hours
        self.rating = rating
    }
}