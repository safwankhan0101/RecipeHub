//
//  RegisterViewModel.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//

import Foundation
import Combine

@MainActor
final class RegisterViewModel: ObservableObject {

    @Published var name = ""
    @Published var email = ""
    @Published var password = ""
    @Published var confirmPassword = ""

    @Published var errorMessage = ""
    @Published var isLoading = false

    func signUp() async -> Bool {

        guard !name.isEmpty,
              !email.isEmpty,
              !password.isEmpty,
              !confirmPassword.isEmpty else {

            errorMessage = "Please fill all fields."
            return false
        }

        guard password == confirmPassword else {

            errorMessage = "Passwords do not match."
            return false
        }

        isLoading = true

        do {

            let authUser = try await AuthenticationManager.shared.createUser(
                email: email,
                password: password
            )

            let user = DBUser(
                userId: authUser.uid,
                name: name,
                email: email,
                dateCreated: Date()
            )

            try await UserManager.shared.createNewUser(user: user)

            isLoading = false
            return true

        } catch {

            isLoading = false
            errorMessage = error.localizedDescription
            return false

        }

    }

}
