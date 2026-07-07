//
//  LoginViewModel.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//


import SwiftUI
import Firebase
import Combine
@MainActor
final class LoginViewModel: ObservableObject {

    @Published var email = ""
    @Published var password = ""

    @Published var isLoading = false
    @Published var errorMessage = ""

    func signIn() async -> Bool {

        guard !email.isEmpty,
              !password.isEmpty else {

            errorMessage = "Please enter email and password."
            return false
        }

        isLoading = true

        do {

            try await AuthenticationManager.shared.signInUser(
                email: email,
                password: password
            )

            isLoading = false
            return true

        } catch {

            isLoading = false
            errorMessage = error.localizedDescription
            return false
        }
    }
}
