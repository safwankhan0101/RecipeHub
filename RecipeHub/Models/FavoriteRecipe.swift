//
//  FavoriteRecipe.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//

import Foundation

struct FavoriteRecipe: Identifiable {

    var id: String?

    let userId: String
    let recipeId: String
    let recipeName: String
    let imageURL: String
}
