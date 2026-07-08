//
//  HomeViewModel.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//


import Foundation
import Combine


@MainActor
final class HomeViewModel: ObservableObject {

    @Published var meals: [Meal] = []

    @Published var searchText = ""

    @Published var isLoading = false

    @Published var errorMessage = ""

    func searchRecipes() async {

        guard !searchText.isEmpty else {
            meals = []
            return
        }

        isLoading = true
        errorMessage = ""

        do {

            meals = try await RecipeService.shared.searchRecipes(
                query: searchText
            )

        } catch {

            errorMessage = error.localizedDescription

        }

        isLoading = false

    }

}
//import Foundation
//import Combine
//
//@MainActor
//final class HomeViewModel: ObservableObject {
//
//    @Published var searchText = ""
//
//    let categories: [Category] = [
//
//        Category(title: "Breakfast", icon: "sun.max.fill"),
//        Category(title: "Lunch", icon: "fork.knife"),
//        Category(title: "Dinner", icon: "moon.fill"),
//        Category(title: "Dessert", icon: "birthday.cake.fill"),
//        Category(title: "Drinks", icon: "cup.and.saucer.fill")
//
//    ]
//
//    let popularRecipes: [Recipe] = [
//
//        Recipe(
//            title: "Chicken Burger",
//            image: "burger",
//            category: "Fast Food",
//            time: "20 min",
//            rating: 4.8
//        ),
//
//        Recipe(
//            title: "Pizza",
//            image: "pizza",
//            category: "Italian",
//            time: "30 min",
//            rating: 4.9
//        )
//
//    ]
//
//    let latestRecipes: [Recipe] = [
//
//        Recipe(
//            title: "Pasta",
//            image: "pasta",
//            category: "Italian",
//            time: "15 min",
//            rating: 4.7
//        ),
//
//        Recipe(
//            title: "Salad",
//            image: "salad",
//            category: "Healthy",
//            time: "10 min",
//            rating: 4.5
//        )
//
//    ]
//
//}
