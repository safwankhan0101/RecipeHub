//
//  AuthenticationManager.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//

import FirebaseAuth
import Firebase


final class AuthenticationManager {

    static let shared = AuthenticationManager()
    private init() { }

    @discardableResult
    func signInUser(
        email: String,
        password: String
    ) async throws -> AuthDataResultModel {

        let authDataResult = try await Auth.auth().signIn(
            withEmail: email,
            password: password
        )

        return AuthDataResultModel(user: authDataResult.user)
    }

    @discardableResult
    func createUser(
        email: String,
        password: String
    ) async throws -> AuthDataResultModel {

        let authDataResult = try await Auth.auth().createUser(
            withEmail: email,
            password: password
        )

        return AuthDataResultModel(user: authDataResult.user)
    }
    
    func resetPassword(email: String) async throws {
        try await Auth.auth().sendPasswordReset(withEmail: email)
    }

    func getCurrentUserID() -> String? {
        Auth.auth().currentUser?.uid
    }

    func getCurrentUser() -> User? {
        Auth.auth().currentUser
    }

    func signOut() throws {
        try Auth.auth().signOut()
    }
}
