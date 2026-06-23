//
//  RootView.swift
//  project-ebongiorno
//
//  App entry view and auth gate: shows the tab bar when logged in,
//  otherwise the login screen.
//

import SwiftUI

struct RootView: View {
    @EnvironmentObject var store: GamefolioStore

    var body: some View {
        if store.isLoggedIn {
            MainTabView()
        } else {
            LoginView()
        }
    }
}

#Preview {
    RootView()
        .environmentObject(GamefolioStore())
}
