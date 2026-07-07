//
//  ForgotPasswordView.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//

import SwiftUI

struct ForgotPasswordView: View {

    @StateObject private var viewModel = ForgotPasswordViewModel()

    var body: some View {

        VStack(spacing: 25) {

            Spacer()

            Image(systemName: "lock.rotation")
                .font(.system(size: 70))
                .foregroundStyle(.orange)

            Text("Forgot Password")
                .font(.largeTitle.bold())

            Text("Enter your email address and we'll send you a password reset link.")

                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)

            TextField("Email", text: $viewModel.email)
                .keyboardType(.emailAddress)
                .textInputAutocapitalization(.never)
                .padding()
                .background(Color(.systemGray6))
                .clipShape(RoundedRectangle(cornerRadius: 14))

            if !viewModel.errorMessage.isEmpty {

                Text(viewModel.errorMessage)
                    .foregroundStyle(.red)

            }

            if !viewModel.successMessage.isEmpty {

                Text(viewModel.successMessage)
                    .foregroundStyle(.green)

            }

            Button {

                Task {
                    await viewModel.resetPassword()
                }

            } label: {

                if viewModel.isLoading {

                    ProgressView()

                } else {

                    Text("Send Reset Link")
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)

                }

            }
            .frame(height: 55)
            .background(Color.orange)
            .clipShape(RoundedRectangle(cornerRadius: 16))

            Spacer()

        }
        .padding()
        .navigationTitle("Forgot Password")

    }

}

#Preview {

    NavigationStack {

        ForgotPasswordView()

    }

}
