//
//  project_ebongiornoApp.swift
//  project-ebongiorno
//
//  Created by Emily Bongiorno on 6/21/26.
//

import SwiftUI

@main
struct project_ebongiornoApp: App {
    @StateObject private var store = GamefolioStore()
    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(store)
        }
    }
}
