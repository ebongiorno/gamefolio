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

    private let options = ["system", "light", "dark"]

    var body: some View {
        List {
            Section {
                Picker("Appearance", selection: $preferredAppearance) {
                    Text("System").tag("system")
                    Text("Light").tag("light")
                    Text("Dark").tag("dark")
                }
                .pickerStyle(.inline)
            } header: {
                Text("Appearance")
            } footer: {
                Text("Choose how GameFolio looks. System follows your device setting.")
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
