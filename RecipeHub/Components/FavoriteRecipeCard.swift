//
//  FavoriteRecipeCard.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//

import SwiftUI

struct FavoriteRecipeCard: View {

    let recipe: FavoriteRecipe

    var body: some View {

        HStack {

            AsyncImage(url: URL(string: recipe.imageURL)) { image in

                image
                    .resizable()

            } placeholder: {

                ProgressView()

            }
            .frame(width: 80, height: 80)
            .clipShape(RoundedRectangle(cornerRadius: 10))

            VStack(alignment: .leading) {

                Text(recipe.recipeName)
                    .font(.headline)

            }

            Spacer()

        }
        .padding()

    }

}

#Preview {

    FavoriteRecipeCard(
        recipe: FavoriteRecipe(
            id: "1",
            userId: "123",
            recipeId: "111",
            recipeName: "Chicken Curry",
            imageURL: ""
        )
    )

}
