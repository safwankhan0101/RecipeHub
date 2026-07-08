//
//  RecipeDetailViewModel.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//

import Foundation
import Combine

@MainActor
final class RecipeDetailViewModel: ObservableObject {

    @Published var meal: Meal?

    @Published var isLoading = false

    @Published var errorMessage = ""
    @Published var showSavedAlert = false
    let mealID: String

    init(mealID: String) {

        self.mealID = mealID

    }

    func loadMeal() async {

        isLoading = true

        do {

            meal = try await RecipeService.shared.fetchMealDetail(
                id: mealID
            )

        } catch {

            errorMessage = error.localizedDescription

        }

        isLoading = false

    }
    func addToFavorites() async {

        guard let meal else { return }

        guard let userID = AuthenticationManager.shared.getCurrentUserID() else {
            return
        }

        let favorite = FavoriteRecipe(
            userId: userID,
            recipeId: meal.idMeal,
            recipeName: meal.strMeal,
            imageURL: meal.strMealThumb
        )

        do {

            try await FavoriteService.shared.saveRecipe(favorite)

            showSavedAlert = true

        } catch {

            print(error)

        }

    }

}
