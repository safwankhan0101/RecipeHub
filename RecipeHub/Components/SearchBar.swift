//
//  SearchBar.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//

import SwiftUI

struct SearchBar: View {

    @Binding var text: String

    var body: some View {

        HStack {

            Image(systemName: "magnifyingglass")

            TextField(
                "Search recipes...",
                text: $text
            )

            if !text.isEmpty {

                Button {

                    text = ""

                } label: {

                    Image(systemName: "xmark.circle.fill")

                }

            }

        }
        .padding()
        .background(Color(.systemGray6))
        .clipShape(RoundedRectangle(cornerRadius: 16))

    }

}

#Preview {

    SearchBar(text: .constant(""))

}
