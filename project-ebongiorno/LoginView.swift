//
//  LoginView.swift
//  project-ebongiorno
//
//  Created by Emily Bongiorno on 6/22/26.
//

import SwiftUI

struct LoginView: View {
    @State private var email = ""
    @State private var password = ""
 
    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea()

            VStack(spacing: 25) {

                //Header
                HStack {
                   ZStack {
                        Image(systemName: "bookmark.fill")
                            .font(.system(size: 28))
                            .foregroundColor(.white)

                        Image(systemName: "bookmark.fill")
                            .font(.system(size: 24))
                            .foregroundColor(Color(red: 0.02, green: 0.09, blue: 0.33))
                    }
                   // Spacer()
                    Text("GameFolio")
                        .font(.custom("Jersey25-Regular", size: 40))
                    //Spacer()
                    ZStack {
                         Image(systemName: "bookmark.fill")
                             .font(.system(size: 28))
                             .foregroundColor(.white)

                         Image(systemName: "bookmark.fill")
                             .font(.system(size: 24))
                             .foregroundColor(Color(red: 0.02, green: 0.09, blue: 0.33))
                     }
                }
                .foregroundStyle(.white)
                .padding(.horizontal)

                Divider()
                    .overlay(.white.opacity(0.3))

                //Login Title
                Text("Log In")
                    .font(.custom("Jersey25-Regular", size: 30))
                    .foregroundStyle(.white)

                Spacer()
            }
            .padding()
        }
    }
}

#Preview {
    LoginView()
}
