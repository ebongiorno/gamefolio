//
//  RootView.swift
//  project-ebongiorno
//
//  Created by Brian Hlonggul on 6/23/26.
//
//  App entry view. The app opens straight into the tab bar (as a guest
//  until the user logs in from the Profile tab).
//

import SwiftUI

struct RootView: View {
    @EnvironmentObject var store: GamefolioStore

    var body: some View {
        MainTabView()
    }
}

#Preview {
    RootView()
        .environmentObject(GamefolioStore())
}
