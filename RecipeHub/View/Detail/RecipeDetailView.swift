//
//  RecipeDetailView.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//

import SwiftUI

struct RecipeDetailView: View {

    @StateObject private var viewModel: RecipeDetailViewModel

    init(mealID: String) {
        _viewModel = StateObject(
            wrappedValue: RecipeDetailViewModel(mealID: mealID)
        )
    }
   
    var body: some View {

        ScrollView {

            if viewModel.isLoading {

                LoadingView()

            } else if let meal = viewModel.meal {

                VStack(alignment: .leading, spacing: 20) {

                    AsyncImage(
                        url: URL(string: meal.strMealThumb)
                    ) { image in

                        image
                            .resizable()
                            .scaledToFill()

                    } placeholder: {

                        ProgressView()

                    }
                    .frame(height: 300)
                    .frame(maxWidth: .infinity)
                    .clipped()

                    Text(meal.strMeal)
                        .font(.largeTitle.bold())

                    Text("Category: \(meal.strCategory ?? "")")

                    Text("Area: \(meal.strArea ?? "")")

                    Divider()

                    Text("Ingredients")
                        .font(.title2.bold())

                    ForEach(meal.ingredients, id: \.self) {

                        IngredientRow(
                            ingredient: $0
                        )

                    }

                    Divider()

                    Text("Instructions")
                        .font(.title2.bold())

                    Text(meal.strInstructions ?? "")

                    if let youtube = meal.strYoutube {

                        YouTubeButton(url: youtube)

                    }

                }
                .padding()

            }

        }
        .navigationTitle("Recipe")
        .navigationBarTitleDisplayMode(.inline)
        .task {

            await viewModel.loadMeal()

        }
        .alert("Success",
               isPresented: $viewModel.showSavedAlert) {

            Button("OK") { }

        } message: {

            Text("Recipe added to favorites.")

        }
        .toolbar {

            ToolbarItem(placement: .topBarTrailing) {

                Button {

                    Task {

                        await viewModel.addToFavorites()

                    }

                } label: {

                    Image(systemName: "heart")

                }

            }

        }

    }

}

#Preview {

    NavigationStack {

        RecipeDetailView(mealID: "52772")

    }

}
