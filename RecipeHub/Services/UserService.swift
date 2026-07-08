//
//  UserService.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//

import Foundation
import FirebaseFirestore
import FirebaseAuth

final class UserService {

    static let shared = UserService()

    private init() {}

    private let db = Firestore.firestore()

    func getUser() async throws -> UserProfile {

        guard let user = Auth.auth().currentUser else {
            throw URLError(.badServerResponse)
        }

        let document = try await db
            .collection("users")
            .document(user.uid)
            .getDocument()

        let data = document.data() ?? [:]

        return UserProfile(
            id: user.uid,
            name: data["name"] as? String ?? "Unknown",
            email: data["email"] as? String ?? "",
            photoURL: data["photoURL"] as? String,
            joinedDate: (data["joinedDate"] as? Timestamp)?.dateValue() ?? Date()
        )

    }

}
