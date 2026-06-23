//
//  SignUpView.swift
//  project-ebongiorno
//
//  Created by Emily Bongiorno on 6/22/26.
//

import SwiftUI

struct SignUpView: View {

    @State private var username = ""
    @State private var email = ""
    @State private var password = ""
    @State private var confirmPassword = ""

    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea()
            
            VStack(spacing: 20) {
                // Header
                Text("Create Account")
                        .font(.custom("Jersey25-Regular", size: 40))
                        .foregroundStyle(.white)

                Divider()
                    .overlay(.white.opacity(0.3))

                

                Spacer()
            }
            .padding()
        }
    }

    func createAccount() {
        //logic here later
    }
}

#Preview {
    SignUpView()
}
