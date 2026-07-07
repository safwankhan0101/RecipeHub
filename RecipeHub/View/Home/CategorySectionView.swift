//
//  CategorySectionView.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//

import SwiftUI

struct CategorySectionView: View {

    let categories: [Category]

    var body: some View {

        VStack(alignment: .leading, spacing: 15) {

            Text("Categories")
                .font(.title2.bold())

            ScrollView(.horizontal, showsIndicators: false) {

                HStack(spacing: 16) {

                    ForEach(categories) { category in

                        CategoryCard(category: category)

                    }

                }

            }

        }

    }

}

#Preview {

    CategorySectionView(
        categories: [

            Category(title: "Breakfast", icon: "sun.max.fill"),

            Category(title: "Lunch", icon: "fork.knife"),

            Category(title: "Dinner", icon: "moon.fill")

        ]
    )

}
