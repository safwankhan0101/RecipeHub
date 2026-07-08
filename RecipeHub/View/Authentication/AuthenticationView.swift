//
//  AuthenticationView.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//
import SwiftUI

struct AuthenticationView: View {
    @Binding var showSignInView: Bool
    var body: some View {

        NavigationStack {

            VStack(spacing: 35) {

                Spacer()

                Image(systemName: "fork.knife.circle.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 120, height: 120)
                    .foregroundStyle(.orange)

                Text("RecipeHub")
                    .font(.largeTitle.bold())

                Text("Discover thousands of delicious recipes from around the world.")
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.secondary)
                    .padding(.horizontal)

                Spacer()

                NavigationLink {

                    LoginView(showSignInView: $showSignInView)

                } label: {

                    Text("Continue with Email")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(height: 55)
                        .frame(maxWidth: .infinity)
                        .background(.orange)
                        .clipShape(RoundedRectangle(cornerRadius: 16))

                }

                .padding(.horizontal)

            }
            .navigationBarHidden(true)

        }

    }

}

#Preview {

    NavigationStack {

        AuthenticationView(
            showSignInView: .constant(false)
        )

    }

}

