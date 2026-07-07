//
//  UserManager.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//

import Foundation
import FirebaseFirestore


final class UserManager {

    static let shared = UserManager()

    private init() {}

    private let database = Firestore.firestore()

    private var userCollection: CollectionReference {
        database.collection("users")
    }

    func createNewUser(user: DBUser) async throws {

        try userCollection
            .document(user.userId)
            .setData(from: user)

    }

}
