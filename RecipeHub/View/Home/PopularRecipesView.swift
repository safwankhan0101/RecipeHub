//
//  PopularRecipesView.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//

import SwiftUI

struct PopularRecipesView: View {

    let recipes: [Recipe]

    var body: some View {

        VStack(alignment: .leading, spacing: 15) {

            HStack {

                Text("Popular Recipes")
                    .font(.title2.bold())

                Spacer()

                Button("See All") {

                }

                .font(.caption)

            }

            ScrollView(.horizontal, showsIndicators: false) {

                HStack(spacing: 20) {

                    ForEach(recipes) { recipe in

                        RecipeCard(recipe: recipe)

                    }

                }

            }

        }

    }
}

#Preview {

    PopularRecipesView(
        recipes: [
            Recipe(
                title: "Chicken Burger",
                image: "burger",
                category: "Fast Food",
                time: "20 min",
                rating: 4.8
            )
        ]
    )

}
