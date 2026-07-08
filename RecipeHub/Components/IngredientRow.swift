//
//  IngredientRow.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//

import SwiftUI

struct IngredientRow: View {

    let ingredient: String

    var body: some View {

        HStack {

            Image(systemName: "circle.fill")
                .font(.system(size: 8))
                .foregroundStyle(.orange)

            Text(ingredient)

            Spacer()

        }

    }

}

#Preview {
    IngredientRow(ingredient: "Chicken")
}
