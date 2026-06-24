//
//  PreferencesView.swift
//  project-ebongiorno
//
//  Created by Brian Hlonggul on 6/23/26.
//
//  Preferences sub-page. The Appearance setting is persisted and drives the
//  whole app's Light/Dark (applied in RootView via preferredColorScheme).
//

import SwiftUI

struct PreferencesView: View {
    @AppStorage("preferredAppearance") private var preferredAppearance = "dark"

    // The toggle's position mirrors the active theme: on = Dark, off = Light.
    private var isDarkMode: Binding<Bool> {
        Binding(
            get: { preferredAppearance != "light" },
            set: { preferredAppearance = $0 ? "dark" : "light" }
        )
    }

    var body: some View {
        List {
            Section {
                Toggle("Dark Mode", isOn: isDarkMode)
                    .tint(Theme.accent)
            } header: {
                Text("Appearance")
            } footer: {
                Text("Switch between Dark and Light themes.")
                    .foregroundColor(.gray)
            }
            .listRowBackground(Color.gray.opacity(0.2))
        }
        .font(.custom("Jersey25-Regular", size: 18))
        .foregroundColor(.primary)
        .scrollContentBackground(.hidden)
        .background(Theme.background.ignoresSafeArea())
        .navigationTitle("Preferences")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(Theme.background, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
    }
}

#Preview {
    NavigationStack { PreferencesView() }
}
