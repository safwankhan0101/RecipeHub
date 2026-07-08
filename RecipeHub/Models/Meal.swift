//
//  Meal.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//

import Foundation

struct Meal: Codable, Identifiable {

    let idMeal: String
    let strMeal: String
    let strMealThumb: String

    let strCategory: String?
    let strArea: String?

    let strInstructions: String?

    let strYoutube: String?

    let strIngredient1: String?
    let strIngredient2: String?
    let strIngredient3: String?
    let strIngredient4: String?
    let strIngredient5: String?

    var id: String {
        idMeal
    }

    var ingredients: [String] {

        [
            strIngredient1,
            strIngredient2,
            strIngredient3,
            strIngredient4,
            strIngredient5
        ]
        .compactMap { $0 }
        .filter { !$0.isEmpty }

    }

}
