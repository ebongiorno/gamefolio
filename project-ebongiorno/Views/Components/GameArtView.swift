//
//  GameArtView.swift
//  project-ebongiorno
//
//  Created by Brian Hlonggul on 6/23/26.
//
//  Game artwork that fills its frame: shows the asset named by game.imageName
//  if it exists, otherwise a genre-tinted placeholder. Caller sets frame/clip.
//

import SwiftUI

struct GameArtView: View {
    let game: Game

    var body: some View {
        GeometryReader { geo in
            ZStack {
                if let data = game.imageData, let ui = UIImage(data: data) {
                    Image(uiImage: ui)
                        .resizable()
                        .scaledToFill()
                } else if let name = game.imageName, let ui = UIImage(named: name) {
                    Image(uiImage: ui)
                        .resizable()
                        .scaledToFill()
                } else {
                    LinearGradient(
                        colors: [base.opacity(0.85), base.opacity(0.35)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                    Image(systemName: "gamecontroller.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: geo.size.width * 0.3)
                        .foregroundColor(.white.opacity(0.55))
                }
            }
            .frame(width: geo.size.width, height: geo.size.height)
            .clipped()
        }
    }

    // A simple per-genre tint so placeholders aren't all identical.
    private var base: Color {
        switch game.genre {
        case .action:     return .red
        case .adventure:  return .green
        case .rpg:        return .purple
        case .platformer: return .orange
        case .puzzle:     return .blue
        case .strategy:   return .teal
        case .simulation: return .mint
        case .indie:      return .pink
        case .other:      return .gray
        }
    }
}

#Preview {
    let store = GamefolioStore()
    return VStack(spacing: 16) {
        GameArtView(game: store.catalog[0])
            .frame(height: 200)
            .cornerRadius(12)
        GameArtView(game: store.catalog[2])
            .frame(width: 80, height: 80)
            .clipShape(RoundedRectangle(cornerRadius: 8))
    }
    .padding()
    .background(Color.black)
}
