//
//  NotificationsSettingsView.swift
//  project-ebongiorno
//
//  Created by Brian Hlonggul on 6/23/26.
//
//  Notifications sub-page: persisted preference toggles (not yet wired to
//  the system notification service).
//

import SwiftUI

struct NotificationsSettingsView: View {
    @AppStorage("notificationsEnabled") private var notificationsEnabled = true
    @AppStorage("notifyFriendRequests") private var notifyFriendRequests = true
    @AppStorage("notifyNewPlaylists") private var notifyNewPlaylists = true

    var body: some View {
        List {
            Section {
                Toggle("Allow Notifications", isOn: $notificationsEnabled)
            } footer: {
                Text("Not yet connected to system notifications.")
                    .foregroundColor(.gray)
            }
            .listRowBackground(Color.gray.opacity(0.2))

            Section("Notify me about") {
                Toggle("Friend Requests", isOn: $notifyFriendRequests)
                Toggle("New Playlists", isOn: $notifyNewPlaylists)
            }
            .listRowBackground(Color.gray.opacity(0.2))
            .disabled(!notificationsEnabled)
        }
        .font(.custom("Jersey25-Regular", size: 18))
        .foregroundColor(.white)
        .scrollContentBackground(.hidden)
        .background(Color.black.ignoresSafeArea())
        .navigationTitle("Notifications")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(.black, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbarColorScheme(.dark, for: .navigationBar)
    }
}

#Preview {
    NavigationStack { NotificationsSettingsView() }
}
