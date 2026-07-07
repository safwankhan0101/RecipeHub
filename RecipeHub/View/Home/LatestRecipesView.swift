//
//  LatestRecipesView.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//

import SwiftUI

struct LatestRecipesView: View {

    let recipes: [Recipe]

    var body: some View {

        VStack(alignment: .leading, spacing: 15) {

            HStack {

                Text("Latest Recipes")
                    .font(.title2.bold())

                Spacer()

                Button("See All") {

                }

                .font(.caption)

            }

            VStack(spacing: 20) {

                ForEach(recipes) { recipe in

                    RecipeCard(recipe: recipe)

                }

            }

        }

    }
}

#Preview {

    LatestRecipesView(
        recipes: [
            Recipe(
                title: "Pasta",
                image: "pasta",
                category: "Italian",
                time: "15 min",
                rating: 4.7
            )
        ]
    )

}
