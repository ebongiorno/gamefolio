//
//  PreferencesView.swift
//  project-ebongiorno
//
//  Created by Brian Hlonggul on 6/23/26.
//
//  Preferences sub-page. The appearance setting is persisted but not yet
//  active — real light/dark theming is a later UI pass.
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
                Text("Light/Dark theming is coming soon — GameFolio currently uses Dark.")
                    .foregroundColor(.gray)
            }
            .listRowBackground(Color.gray.opacity(0.2))
        }
        .font(.custom("Jersey25-Regular", size: 18))
        .foregroundColor(.white)
        .scrollContentBackground(.hidden)
        .background(Color.black.ignoresSafeArea())
        .navigationTitle("Preferences")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(.black, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbarColorScheme(.dark, for: .navigationBar)
    }
}

#Preview {
    NavigationStack { PreferencesView() }
}
