//
//  ProfileViewModel.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//

import Foundation
import Combine

@MainActor
final class ProfileViewModel: ObservableObject {

    @Published var user: UserProfile?

    @Published var isLoading = false

    func loadProfile() async {

        isLoading = true

        do {

            user = try await UserService.shared.getUser()

        } catch {

            print(error)

        }

        isLoading = false

    }
    
    func logout() throws {
        try AuthenticationManager.shared.signOut()
    }

}
