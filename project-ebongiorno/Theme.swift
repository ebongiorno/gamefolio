//
//  Theme.swift
//  project-ebongiorno
//
//  Created by Brian Hlonggul on 6/24/26.
//
//  Central colors so the app can flip between Light and Dark. Screen and card
//  surfaces adapt to the active color scheme; the navy accent is a fixed brand
//  color that always pairs with white text (Theme.onAccent).
//

import SwiftUI

enum Theme {
    /// Full-screen background (black in Dark, white in Light).
    static let background = Color(uiColor: .systemBackground)
    /// Subtle card/row background that adapts with the scheme.
    static let card = Color(uiColor: .secondarySystemBackground)
    /// Fixed brand accent (navy) used for buttons, stat cards, chips.
    static let accent = Color(red: 0.02, green: 0.09, blue: 0.33)
    /// Text/icon color that sits on the navy accent — always white.
    static let onAccent = Color.white
}
