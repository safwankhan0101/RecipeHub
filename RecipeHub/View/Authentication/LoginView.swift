//
//  LoginView.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//

import SwiftUI

struct LoginView: View {

    @StateObject private var viewModel = LoginViewModel()

    @State private var showHome = false
    @Binding var showSignInView: Bool

    var body: some View {

        VStack(spacing: 20) {

            Spacer()

            Text("Welcome Back")
                .font(.largeTitle.bold())

            Text("Sign in to continue")
                .foregroundStyle(.secondary)

            TextField("Email", text: $viewModel.email)
                .textInputAutocapitalization(.never)
                .keyboardType(.emailAddress)
                .padding()
                .background(Color(.systemGray6))
                .clipShape(RoundedRectangle(cornerRadius: 14))

            SecureField("Password", text: $viewModel.password)
                .padding()
                .background(Color(.systemGray6))
                .clipShape(RoundedRectangle(cornerRadius: 14))

            if !viewModel.errorMessage.isEmpty {

                Text(viewModel.errorMessage)
                    .foregroundColor(.red)
                    .font(.caption)

            }

            Button {

                Task {

                    let success = await viewModel.signIn()

                    if success {

                        showHome = true

                    }

                }

            } label: {

                if viewModel.isLoading {

                    ProgressView()
                        .frame(maxWidth: .infinity)

                } else {

                    Text("Login")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                }

            }
            .frame(height: 55)
            .background(Color.orange)
            .clipShape(RoundedRectangle(cornerRadius: 16))

            NavigationLink("Forgot Password?") {

                ForgotPasswordView()

            }

            Spacer()

            HStack {

                Text("Don't have an account?")

                NavigationLink("Register") {

                    RegisterView(showSignInView: $showSignInView)

                }

            }

        }
        .padding()
        .navigationDestination(isPresented: $showHome) {

            HomeView()

        }

    }
}
#Preview {

    NavigationStack {

        LoginView(
            showSignInView: .constant(false)
        )

    }

}
