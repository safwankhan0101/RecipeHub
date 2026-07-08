//
//  RecipeService.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//

import Foundation


final class RecipeService {

    static let shared = RecipeService()

    private init() { }

    func searchRecipes(query: String) async throws -> [Meal] {

        let endpoint = APIEndpoint.searchMeal(query)

        let response: MealResponse = try await NetworkManager.shared.fetch(
            urlString: endpoint,
            type: MealResponse.self
        )

        return response.meals ?? []
    }

    func fetchMealDetail(id: String) async throws -> Meal {

        let endpoint = "https://www.themealdb.com/api/json/v1/1/lookup.php?i=\(id)"

        let response: MealDetailResponse = try await NetworkManager.shared.fetch(
            urlString: endpoint,
            type: MealDetailResponse.self
        )

        guard let meal = response.meals?.first else {
            throw URLError(.badServerResponse)
        }

        return meal
    }
}
//import Foundation
//
//final class RecipeService {
//
//    static let shared = RecipeService()
//
//    private init() { }
//
//    func searchRecipes(
//        query: String
//    ) async throws -> [Meal] {
//
//        let endpoint = APIEndpoint.searchMeal(query)
//
//        let response: MealResponse = try await NetworkManager.shared.fetch(
//            urlString: endpoint,
//            type: MealResponse.self
//        )
//
//        return response.meals ?? []
//
//    }
//
//}
