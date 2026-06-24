//
//  SettingsView.swift
//  project-ebongiorno
//
//  Created by Brian Hlonggul on 6/23/26.
//
//  iOS-style settings: a top-level list that drills down into Account,
//  Notifications, Preferences, and About, plus Log Out.
//

import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var store: GamefolioStore
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            List {
                Section {
                    NavigationLink {
                        AccountSettingsView()
                    } label: {
                        settingsRow("Account", systemImage: "person.crop.circle")
                    }
                    NavigationLink {
                        NotificationsSettingsView()
                    } label: {
                        settingsRow("Notifications", systemImage: "bell")
                    }
                    NavigationLink {
                        PreferencesView()
                    } label: {
                        settingsRow("Preferences", systemImage: "slider.horizontal.3")
                    }
                    NavigationLink {
                        AboutView()
                    } label: {
                        settingsRow("About", systemImage: "info.circle")
                    }
                }
                .listRowBackground(Color.gray.opacity(0.2))

                if store.isLoggedIn {
                    Section {
                        Button(role: .destructive) {
                            store.logout()
                            dismiss()
                        } label: {
                            Text("Log Out")
                                .font(.custom("Jersey25-Regular", size: 18))
                        }
                    }
                    .listRowBackground(Color.gray.opacity(0.2))
                }
            }
            .scrollContentBackground(.hidden)
            .background(Color.black.ignoresSafeArea())
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(.black, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { dismiss() }
                        .foregroundColor(.white)
                }
            }
        }
    }

    private func settingsRow(_ title: String, systemImage: String) -> some View {
        Label {
            Text(title)
                .font(.custom("Jersey25-Regular", size: 18))
                .foregroundColor(.white)
        } icon: {
            Image(systemName: systemImage)
                .foregroundColor(.white)
        }
    }
}

#Preview {
    let store = GamefolioStore()
    store.currentUser = store.users.first
    return SettingsView()
        .environmentObject(store)
}
