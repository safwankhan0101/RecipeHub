//
//  SplashView.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//

import SwiftUI

struct SplashView: View {

    @StateObject private var viewModel = SplashViewModel()
    @Binding var showSignInView: Bool
    var body: some View {

        Group {

            if viewModel.isLoading {

                SplashContentView()

            } else {

                if viewModel.isLoggedIn {

                    HomeView()

                } else {

                    AuthenticationView(showSignInView: $showSignInView)

                }

            }

        }
        .task {
            await viewModel.checkAuthentication()
        }

    }
}

#Preview {
    SplashView(showSignInView: .constant(false))
}

private struct SplashContentView: View {

    @State private var scale: CGFloat = 0.6
    @State private var opacity = 0.3

    var body: some View {

        ZStack {

            LinearGradient(
                colors: [.orange, .red],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 20) {

                Image(systemName: "fork.knife.circle.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 120, height: 120)
                    .foregroundStyle(.white)
                    .scaleEffect(scale)
                    .opacity(opacity)

                Text("RecipeHub")
                    .font(.largeTitle.bold())
                    .foregroundStyle(.white)

                ProgressView()
                    .tint(.white)

            }

        }
        .onAppear {

            withAnimation(.easeInOut(duration: 1.2)) {

                scale = 1
                opacity = 1

            }

        }

    }
}
