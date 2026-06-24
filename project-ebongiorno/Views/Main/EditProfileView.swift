//
//  EditProfileView.swift
//  project-ebongiorno
//
//  Created by Brian Hlonggul on 6/23/26.
//
//  Sheet for editing the current user's name, username, and bio.
//

import SwiftUI
import PhotosUI

struct EditProfileView: View {
    @EnvironmentObject var store: GamefolioStore
    @ObservedObject var user: User
    @Environment(\.dismiss) private var dismiss

    // Local working copies so Cancel discards and Save commits.
    @State private var name: String
    @State private var username: String
    @State private var bio: String
    @State private var avatarData: Data?
    @State private var photoItem: PhotosPickerItem?

    private let navy = Color(red: 0.02, green: 0.09, blue: 0.33)

    init(user: User) {
        self.user = user
        _name = State(initialValue: user.name)
        _username = State(initialValue: user.username)
        _bio = State(initialValue: user.bio)
        _avatarData = State(initialValue: user.avatarData)
    }

    private var canSave: Bool {
        !name.trimmingCharacters(in: .whitespaces).isEmpty &&
        !username.trimmingCharacters(in: .whitespaces).isEmpty
    }

    var body: some View {
        ZStack {
            Theme.background.ignoresSafeArea()

            VStack(alignment: .leading, spacing: 20) {
                Text("Edit Profile")
                    .modifier(fontMod(size: 35))

                // Avatar
                VStack(spacing: 10) {
                    AvatarView(data: avatarData, size: 90)
                    PhotosPicker(selection: $photoItem, matching: .images) {
                        Text("Change Photo")
                            .font(.custom("Jersey25-Regular", size: 18))
                            .padding(.horizontal, 18)
                            .padding(.vertical, 8)
                            .background(Capsule().fill(navy))
                    }
                    .foregroundColor(.white)
                }
                .frame(maxWidth: .infinity)

                field(label: "Name", text: $name)
                field(label: "Username", text: $username)

                // Bio (multi-line)
                VStack(alignment: .leading, spacing: 8) {
                    Text("Bio")
                        .modifier(fontMod(size: 20))
                    TextField("", text: $bio, axis: .vertical)
                        .lineLimit(3, reservesSpace: true)
                        .padding()
                        .background(Color.gray.opacity(0.2))
                        .cornerRadius(8)
                        .foregroundStyle(Color.primary)
                }

                Spacer()

                // Cancel / Save
                HStack {
                    Button("Cancel") {
                        dismiss()
                    }
                    .modifier(fontMod(size: 18))
                    .padding(.horizontal, 25)
                    .padding(.vertical, 10)
                    .background(Capsule().fill(Color.gray.opacity(0.3)))

                    Spacer()

                    Button("Save") {
                        user.name = name.trimmingCharacters(in: .whitespaces)
                        user.username = username.trimmingCharacters(in: .whitespaces)
                        user.bio = bio
                        user.avatarData = avatarData
                        // ProfileView observes the store, not this User, so poke
                        // the store's publisher to refresh the header after save.
                        store.currentUser = user
                        store.persist()
                        dismiss()
                    }
                    .font(.custom("Jersey25-Regular", size: 18))
                    .foregroundColor(.white)   // on navy accent
                    .padding(.horizontal, 25)
                    .padding(.vertical, 10)
                    .background(Capsule().fill(navy))
                    .opacity(canSave ? 1 : 0.4)
                    .disabled(!canSave)
                }
            }
            .padding()
        }
        .task(id: photoItem) {
            if let item = photoItem,
               let data = try? await item.loadTransferable(type: Data.self) {
                avatarData = data
            }
        }
    }

    private func field(label: String, text: Binding<String>) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(label)
                .modifier(fontMod(size: 20))
            TextField("", text: text)
                .padding()
                .background(Color.gray.opacity(0.2))
                .cornerRadius(8)
                .foregroundStyle(Color.primary)
        }
    }
}

#Preview {
    EditProfileView(user: User(name: "Test", username: "test", password: "123"))
        .environmentObject(GamefolioStore())
}
