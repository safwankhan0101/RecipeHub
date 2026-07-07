//
//  CategoryCard.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//

import SwiftUI

struct CategoryCard: View {

    let category: Category

    var body: some View {

        VStack(spacing: 10) {

            Image(systemName: category.icon)
                .font(.title2)
                .foregroundStyle(.orange)

            Text(category.title)
                .font(.caption)
                .fontWeight(.medium)

        }
        .frame(width: 90, height: 90)
        .background(Color(.systemGray6))
        .clipShape(RoundedRectangle(cornerRadius: 18))

    }

}

#Preview {

    CategoryCard(
        category: Category(
            title: "Breakfast",
            icon: "sun.max.fill"
        )
    )

}
