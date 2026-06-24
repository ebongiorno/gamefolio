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
    @Environment(\.scenePhase) private var scenePhase

    var body: some View {
        MainTabView()
            .preferredColorScheme(.dark)   // app is all-dark; stops light chrome flashing on tab switches
            .onChange(of: scenePhase) { phase in
                // Persist whenever the app leaves the foreground (covers changes
                // made anywhere, e.g. the Create screen).
                if phase != .active {
                    store.persist()
                }
            }
    }
}

#Preview {
    RootView()
        .environmentObject(GamefolioStore())
}
