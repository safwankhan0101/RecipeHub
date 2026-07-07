//
//  SectionHeader.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//

import SwiftUI

struct SectionHeader: View {

    let title: String

    var action: (() -> Void)?

    var body: some View {

        HStack {

            Text(title)
                .font(.title2.bold())

            Spacer()

            if let action {

                Button("See All") {

                    action()

                }
                .font(.caption)

            }

        }

    }

}

#Preview {

    SectionHeader(title: "Popular Recipes")

}
