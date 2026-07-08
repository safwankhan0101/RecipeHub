//
//  FavoritesView.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//

import SwiftUI

struct FavoritesView: View {

    @StateObject private var viewModel = FavoritesViewModel()

    var body: some View {

        NavigationStack {

            Group {

                if viewModel.isLoading {

                    ProgressView()

                } else if viewModel.favorites.isEmpty {

                    ContentUnavailableView(
                        "No Favorites",
                        systemImage: "heart"
                    )

                } else {

                    List {

                        ForEach(viewModel.favorites) { recipe in

                            NavigationLink {

                                RecipeDetailView(
                                    mealID: recipe.recipeId
                                )

                            } label: {

                                FavoriteRecipeCard(
                                    recipe: recipe
                                )

                            }

                        }
                        .onDelete { indexSet in

                            Task {

                                for index in indexSet {

                                    await viewModel.deleteFavorite(
                                        viewModel.favorites[index]
                                    )

                                }

                            }

                        }

                    }

                }

            }
            .navigationTitle("Favorites")
            .task {

                await viewModel.loadFavorites()

            }

        }

    }

}

#Preview {

    FavoritesView()

}
