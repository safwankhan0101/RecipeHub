//
//  FavoritesViewModel.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//

import Foundation
import Combine

@MainActor
final class FavoritesViewModel: ObservableObject {

    @Published var favorites: [FavoriteRecipe] = []

    @Published var isLoading = false

    func loadFavorites() async {

        guard let uid = AuthenticationManager.shared.getCurrentUserID() else {
            return
        }

        isLoading = true

        do {

            favorites = try await FavoriteService.shared.fetchFavorites(
                userId: uid
            )

        } catch {

            print(error)

        }

        isLoading = false
    }

    func deleteFavorite(_ recipe: FavoriteRecipe) async {

        guard let id = recipe.id else { return }

        do {

            try await FavoriteService.shared.deleteFavorite(id: id)

            favorites.removeAll {
                $0.id == id
            }

        } catch {

            print(error)

        }

    }

}
