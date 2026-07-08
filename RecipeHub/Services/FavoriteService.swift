//
//  FavoriteService.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//
import Foundation
import FirebaseFirestore

final class FavoriteService {

    static let shared = FavoriteService()

    private init() {}

    private let db = Firestore.firestore()

    // MARK: Save

    func saveRecipe(_ recipe: FavoriteRecipe) async throws {

        try await db.collection("favorites")
            .addDocument(data: [
                "userId": recipe.userId,
                "recipeId": recipe.recipeId,
                "recipeName": recipe.recipeName,
                "imageURL": recipe.imageURL
            ])
    }

    // MARK: Get Favorites

    func fetchFavorites(userId: String) async throws -> [FavoriteRecipe] {

        let snapshot = try await db.collection("favorites")
            .whereField("userId", isEqualTo: userId)
            .getDocuments()

        return snapshot.documents.compactMap { document in

            let data = document.data()

            return FavoriteRecipe(
                id: document.documentID,
                userId: data["userId"] as? String ?? "",
                recipeId: data["recipeId"] as? String ?? "",
                recipeName: data["recipeName"] as? String ?? "",
                imageURL: data["imageURL"] as? String ?? ""
            )
        }
    }

    // MARK: Delete

    func deleteFavorite(id: String) async throws {

        try await db.collection("favorites")
            .document(id)
            .delete()

    }

}
