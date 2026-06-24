//
//  FindFriendsView.swift
//  project-ebongiorno
//
//  Created by Brian Hlonggul on 6/24/26.
//
//  Browse/search all other accounts and add them as friends (instant, mutual).
//

import SwiftUI

struct FindFriendsView: View {
    @EnvironmentObject var store: GamefolioStore
    @Environment(\.dismiss) private var dismiss
    @State private var searchText = ""

    private let navy = Color(red: 0.02, green: 0.09, blue: 0.33)

    private var results: [User] {
        let candidates = store.friendCandidates
        if searchText.isEmpty { return candidates }
        let q = searchText.lowercased()
        return candidates.filter {
            $0.name.lowercased().contains(q) || $0.username.lowercased().contains(q)
        }
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()

                VStack(alignment: .leading, spacing: 12) {
                    TextField("", text: $searchText,
                              prompt: Text("Search by name or username").foregroundColor(.gray))
                        .modifier(fontMod(size: 18))
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .padding(10)
                        .background(Color.gray.opacity(0.2))
                        .cornerRadius(8)
                        .padding(.horizontal)
                        .padding(.top)

                    if results.isEmpty {
                        Text("No one to add.")
                            .font(.custom("Jersey25-Regular", size: 16))
                            .foregroundColor(.gray)
                            .frame(maxWidth: .infinity)
                            .padding(.top, 40)
                    } else {
                        ScrollView {
                            VStack(spacing: 12) {
                                ForEach(results) { person in
                                    row(person)
                                }
                            }
                            .padding(.horizontal)
                        }
                    }

                    Spacer()
                }
            }
            .navigationTitle("Find Friends")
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

    private func row(_ person: User) -> some View {
        let friend = store.isFriend(person)
        return HStack(spacing: 12) {
            AvatarView(data: person.avatarData, size: 40)
            VStack(alignment: .leading, spacing: 2) {
                Text(person.name)
                    .modifier(fontMod(size: 18))
                Text("@\(person.username)")
                    .font(.custom("Jersey25-Regular", size: 14))
                    .foregroundColor(.gray)
            }
            Spacer()
            if friend {
                HStack(spacing: 4) {
                    Image(systemName: "checkmark")
                    Text("Friends")
                }
                .font(.custom("Jersey25-Regular", size: 14))
                .foregroundColor(.green)
            } else {
                Button {
                    store.addFriend(person)
                } label: {
                    Text("+ Add")
                        .font(.custom("Jersey25-Regular", size: 16))
                        .padding(.horizontal, 14)
                        .padding(.vertical, 8)
                        .background(Capsule().fill(navy))
                        .foregroundColor(.white)
                }
                .buttonStyle(.plain)
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.gray.opacity(0.2))
        .cornerRadius(12)
    }
}

#Preview {
    let store = GamefolioStore()
    store.currentUser = store.users.first
    return FindFriendsView()
        .environmentObject(store)
}
