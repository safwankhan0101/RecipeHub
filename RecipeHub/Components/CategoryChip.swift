//
//  CategoryChip.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//
import SwiftUI

struct CategoryChip: View {

    let title: String
    let isSelected: Bool

    var body: some View {

        Text(title)
            .font(.subheadline.bold())
            .foregroundStyle(isSelected ? .white : .primary)
            .padding(.horizontal, 18)
            .padding(.vertical, 10)
            .background(

                isSelected ? Color.orange : Color(.systemGray6)

            )
            .clipShape(Capsule())

    }

}

#Preview {

    VStack {

        CategoryChip(
            title: "Breakfast",
            isSelected: true
        )

        CategoryChip(
            title: "Lunch",
            isSelected: false
        )

    }

}
