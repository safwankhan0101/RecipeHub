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

            ScrollView {

                VStack(alignment: .leading, spacing: 25) {

                    SearchBarView(text: $viewModel.searchText)

                    CategorySectionView(
                        categories: viewModel.categories
                    )

                    PopularRecipesView(
                        recipes: viewModel.popularRecipes
                    )

                    LatestRecipesView(
                        recipes: viewModel.latestRecipes
                    )

                }
                .padding()

            }
            .navigationTitle("RecipeHub")

        }

    }

}

#Preview {

    HomeView()

}
