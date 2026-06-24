//
//  SettingsView.swift
//  project-ebongiorno
//
//  Created by Brian Hlonggul on 6/23/26.
//
//  Settings sheet opened from the profile gear: account info + Log Out.
//

import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var store: GamefolioStore
    @Environment(\.dismiss) private var dismiss

    private let navy = Color(red: 0.02, green: 0.09, blue: 0.33)

    private var appVersion: String {
        Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0"
    }

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(alignment: .leading, spacing: 20) {
                HStack {
                    Text("Settings")
                        .modifier(fontMod(size: 35))
                    Spacer()
                    Button("Done") { dismiss() }
                        .font(.custom("Jersey25-Regular", size: 20))
                        .foregroundColor(.white)
                }

                // Account
                if store.isLoggedIn, let user = store.currentUser {
                    Text("Account")
                        .font(.custom("Jersey25-Regular", size: 16))
                        .foregroundColor(.gray)

                    HStack(spacing: 12) {
                        Image(systemName: "person.crop.circle.fill")
                            .font(.system(size: 40))
                            .foregroundColor(.white)
                        VStack(alignment: .leading, spacing: 2) {
                            Text(user.name)
                                .modifier(fontMod(size: 20))
                            Text("@\(user.username)")
                                .font(.custom("Jersey25-Regular", size: 14))
                                .foregroundColor(.gray)
                        }
                        Spacer()
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.gray.opacity(0.2))
                    .cornerRadius(12)
                }

                // About
                HStack {
                    Text("GameFolio")
                        .modifier(fontMod(size: 18))
                    Spacer()
                    Text("v\(appVersion)")
                        .font(.custom("Jersey25-Regular", size: 16))
                        .foregroundColor(.gray)
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.gray.opacity(0.2))
                .cornerRadius(12)

                Spacer()

                // Log out
                if store.isLoggedIn {
                    Button {
                        store.logout()
                        dismiss()
                    } label: {
                        Text("Log Out")
                            .modifier(fontMod(size: 22))
                            .padding(.horizontal, 25)
                            .padding(.vertical, 10)
                            .background(Capsule().fill(navy))
                    }
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.bottom, 20)
                }
            }
            .padding()
        }
    }
}

#Preview {
    let store = GamefolioStore()
    store.currentUser = store.users.first
    return SettingsView()
        .environmentObject(store)
}
