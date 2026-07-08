//
//  APIEndpoint.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//

import Foundation

enum APIEndpoint {

    static let baseURL =
    "https://www.themealdb.com/api/json/v1/1"

    static func searchMeal(_ query: String) -> String {

        "\(baseURL)/search.php?s=\(query)"

    }

}
