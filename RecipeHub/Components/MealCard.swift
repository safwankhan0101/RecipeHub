//
//  MealCard.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//

import SwiftUI

struct MealCard: View {

    let meal: Meal

    var body: some View {

        VStack(alignment: .leading) {

            AsyncImage(url: URL(string: meal.strMealThumb)) { image in

                image
                    .resizable()
                    .scaledToFill()

            } placeholder: {

                ProgressView()

            }
            .frame(height: 220)
            .frame(maxWidth: .infinity)
            .clipped()

            VStack(alignment: .leading, spacing: 8) {

                Text(meal.strMeal)
                    .font(.headline)

                Text(meal.strCategory ?? "Unknown")
                    .foregroundStyle(.secondary)

                Text(meal.strArea ?? "")
                    .font(.caption)

            }
            .padding()

        }
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .shadow(radius: 4)

    }

}

#Preview {

    MealCard(
        meal: Meal(
            idMeal: "1",
            strMeal: "Chicken Curry",
            strMealThumb: "",
            strCategory: "Chicken",
            strArea: "Indian",
            strInstructions: "Cook chicken with spices.",
            strYoutube: "https://youtube.com",
            strIngredient1: "Chicken",
            strIngredient2: "Salt",
            strIngredient3: "Pepper",
            strIngredient4: "Garlic",
            strIngredient5: "Onion"
        )
    )

}
