//
//  HomeView.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//

import SwiftUI

struct HomeView: View {

    @StateObject private var viewModel = HomeViewModel()

    var body: some View {

        NavigationStack {

            VStack {

                SearchBar(text: $viewModel.searchText)

                Button("Search") {

                    Task {

                        await viewModel.searchRecipes()

                    }

                }
                .buttonStyle(.borderedProminent)

                if viewModel.isLoading {

                    LoadingView()

                } else {

                    ScrollView {

                        LazyVStack(spacing: 20) {

                            ForEach(viewModel.meals) { meal in

                                NavigationLink {

                                    RecipeDetailView(
                                        mealID: meal.idMeal
                                    )

                                } label: {

                                    MealCard(meal: meal)

                                }
                                .buttonStyle(.plain)

                            }

                        }

                    }

                }

                if !viewModel.errorMessage.isEmpty {

                    Text(viewModel.errorMessage)
                        .foregroundStyle(.red)

                }

            }
            .padding()
            .navigationTitle("RecipeHub")

        }

    }

}

#Preview {

    HomeView()

}
//import SwiftUI
//
//struct HomeView: View {
//
//    @StateObject private var viewModel = HomeViewModel()
//
//    var body: some View {
//
//        NavigationStack {
//
//            ScrollView {
//
//                VStack(alignment: .leading, spacing: 25) {
//
//                    SearchBarView(text: $viewModel.searchText)
//
//                    CategorySectionView(
//                        categories: viewModel.categories
//                    )
//
//                    PopularRecipesView(
//                        recipes: viewModel.popularRecipes
//                    )
//
//                    LatestRecipesView(
//                        recipes: viewModel.latestRecipes
//                    )
//
//                }
//                .padding()
//
//            }
//            .navigationTitle("RecipeHub")
//
//        }
//
//    }
//
//}
//
//#Preview {
//
//    HomeView()
//
//}
