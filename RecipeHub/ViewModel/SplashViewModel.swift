//
//  SplashViewModel.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//

import Firebase
import FirebaseAuth
import Combine

@MainActor
final class SplashViewModel: ObservableObject {

    @Published var isLoading = true
    @Published var isLoggedIn = false

    func checkAuthentication() async {

        // Splash Delay
        try? await Task.sleep(for: .seconds(2))

        isLoggedIn = Auth.auth().currentUser != nil
        isLoading = false
    }
}
