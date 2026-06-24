//
//  Modifiers.swift
//  project-ebongiorno
//
//  Created by Emily Bongiorno on 6/23/26.
//
import SwiftUI

struct fontMod: ViewModifier { //.modifier(fontMod(size: #))
    let size: CGFloat
    func body(content: Content) -> some View {
        content
           .font(.custom("Jersey25-Regular", size: size))
           .foregroundStyle(Color.primary)   // adapts to Light/Dark
    }
}
