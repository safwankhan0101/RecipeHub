//
//  ForgotPasswordViewModel.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//

import Foundation
import Combine

@MainActor
final class ForgotPasswordViewModel: ObservableObject {

    @Published var email = ""

    @Published var errorMessage = ""
    @Published var successMessage = ""

    @Published var isLoading = false

    func resetPassword() async {

        guard !email.isEmpty else {
            errorMessage = "Please enter your email."
            return
        }

        isLoading = true

        do {

            try await AuthenticationManager.shared.resetPassword(email: email)

            successMessage = "Password reset email has been sent."

            errorMessage = ""

            isLoading = false

        } catch {

            errorMessage = error.localizedDescription

            successMessage = ""

            isLoading = false

        }

    }

}
