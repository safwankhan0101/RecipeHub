//
//  RegisterView.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//

import SwiftUI

struct RegisterView: View {

    @StateObject private var viewModel = RegisterViewModel()

    @State private var navigateToHome = false
    @Binding var showSignInView: Bool
    var body: some View {

        ScrollView {

            VStack(spacing: 20) {

                Text("Create Account")
                    .font(.largeTitle.bold())

                TextField("Full Name", text: $viewModel.name)
                    .padding()
                    .background(Color(.systemGray6))
                    .clipShape(RoundedRectangle(cornerRadius: 14))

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

                SecureField("Confirm Password", text: $viewModel.confirmPassword)
                    .padding()
                    .background(Color(.systemGray6))
                    .clipShape(RoundedRectangle(cornerRadius: 14))

                if !viewModel.errorMessage.isEmpty {

                    Text(viewModel.errorMessage)
                        .foregroundColor(.red)

                }

                Button {

                    Task {

                        let success = await viewModel.signUp()

                        if success {

                            navigateToHome = true

                        }

                    }

                } label: {

                    if viewModel.isLoading {

                        ProgressView()

                    } else {

                        Text("Create Account")
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)

                    }

                }
                .frame(height: 55)
                .background(Color.orange)
                .clipShape(RoundedRectangle(cornerRadius: 16))

            }
            .padding()

        }
        .navigationDestination(isPresented: $navigateToHome) {

            HomeView()

        }

    }

}

#Preview {

        NavigationStack {
            RegisterView(showSignInView: .constant(false))
            
        }
    }

