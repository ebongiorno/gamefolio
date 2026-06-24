//
//  StatCardView.swift
//  project-ebongiorno
//
//  Created by Brian Hlonggul on 6/24/26.
//
//  The navy stat tile (value + label) shared by the user's profile and a
//  friend's profile.
//

import SwiftUI

struct StatCardView: View {
    let value: Int
    let label: String

    var body: some View {
        VStack(spacing: 4) {
            Text("\(value)")
                .font(.custom("Jersey25-Regular", size: 30))
                .foregroundColor(.white)   // on navy accent
            Text(label)
                .font(.custom("Jersey25-Regular", size: 16))
                .foregroundColor(.gray)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 16)
        .background(Theme.accent)
        .cornerRadius(12)
    }
}
