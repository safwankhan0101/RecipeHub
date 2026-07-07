//
//  Recipe.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//

import Foundation

struct Recipe: Identifiable {

    let id = UUID()

    let title: String
    let image: String

    let category: String

    let time: String

    let rating: Double

}
