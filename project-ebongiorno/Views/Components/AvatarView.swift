//
//  AvatarView.swift
//  project-ebongiorno
//
//  Created by Brian Hlonggul on 6/23/26.
//
//  Reusable circular avatar: shows the user's photo if set, else a placeholder.
//

import SwiftUI

struct AvatarView: View {
    let data: Data?
    let size: CGFloat

    var body: some View {
        if let data, let image = UIImage(data: data) {
            Image(uiImage: image)
                .resizable()
                .scaledToFill()
                .frame(width: size, height: size)
                .clipShape(Circle())
        } else {
            Image(systemName: "person.crop.circle.fill")
                .resizable()
                .scaledToFit()
                .frame(width: size, height: size)
                .foregroundColor(.secondary)
        }
    }
}

#Preview {
    ZStack {
        Color.black
        VStack(spacing: 20) {
            AvatarView(data: nil, size: 70)
            AvatarView(data: nil, size: 36)
        }
    }
}
