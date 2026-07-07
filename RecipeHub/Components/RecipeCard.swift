//
//  RecipeCard.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//

import SwiftUI

struct RecipeCard: View {

    let recipe: Recipe

    var body: some View {

        VStack(alignment: .leading, spacing: 10) {

            Image(recipe.image)
                .resizable()
                .scaledToFill()
                .frame(width: 220, height: 150)
                .clipped()

            VStack(alignment: .leading, spacing: 6) {

                Text(recipe.title)
                    .font(.headline)

                Text(recipe.category)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                HStack {

                    Label(recipe.time, systemImage: "clock")

                    Spacer()

                    Label(String(recipe.rating), systemImage: "star.fill")
                        .foregroundStyle(.orange)

                }
                .font(.caption)

            }
            .padding()

        }
        .frame(width: 220)
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 18))
        .shadow(radius: 3)

    }
}

#Preview {

    RecipeCard(
        recipe: Recipe(
            title: "Chicken Burger",
            image: "burger",
            category: "Fast Food",
            time: "20 min",
            rating: 4.8
        )
    )

}
