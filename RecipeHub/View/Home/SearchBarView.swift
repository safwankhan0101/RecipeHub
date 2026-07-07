//
//  SearchBarView.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//

import SwiftUI

struct SearchBarView: View {

    @Binding var text: String

    var body: some View {

        HStack(spacing: 12) {

            Image(systemName: "magnifyingglass")
                .foregroundStyle(.gray)

            TextField("Search recipes...", text: $text)
                .textInputAutocapitalization(.never)

            if !text.isEmpty {

                Button {

                    text = ""

                } label: {

                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(.gray)

                }

            }

        }
        .padding()
        .background(Color(.systemGray6))
        .clipShape(RoundedRectangle(cornerRadius: 16))

    }

}

#Preview {

    SearchBarView(text: .constant(""))

}
