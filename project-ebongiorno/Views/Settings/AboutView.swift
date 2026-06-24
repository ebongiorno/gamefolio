//
//  AboutView.swift
//  project-ebongiorno
//
//  Created by Brian Hlonggul on 6/23/26.
//
//  About sub-page: app info and developer credits.
//

import SwiftUI

struct AboutView: View {
    private var version: String {
        Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0"
    }
    private var build: String {
        Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "1"
    }

    var body: some View {
        List {
            Section {
                infoRow("Version", "\(version) (\(build))")
                infoRow("Course", "CPSC 411")
            } header: {
                Text("GameFolio")
            }
            .listRowBackground(Color.gray.opacity(0.2))

            Section("Developers") {
                infoRow("Brian Hlonggul", "")
                infoRow("Emily Bongiorno", "")
                infoRow("Emma Lopez", "")
            }
            .listRowBackground(Color.gray.opacity(0.2))
        }
        .font(.custom("Jersey25-Regular", size: 18))
        .foregroundColor(.white)
        .scrollContentBackground(.hidden)
        .background(Color.black.ignoresSafeArea())
        .navigationTitle("About")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(.black, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbarColorScheme(.dark, for: .navigationBar)
    }

    private func infoRow(_ label: String, _ value: String) -> some View {
        HStack {
            Text(label)
                .foregroundColor(.white)
            Spacer()
            Text(value)
                .foregroundColor(.gray)
        }
    }
}

#Preview {
    NavigationStack { AboutView() }
}
