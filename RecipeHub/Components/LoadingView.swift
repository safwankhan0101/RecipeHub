//
//  LoadingView.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//

import SwiftUI

struct LoadingView: View {

    var body: some View {

        VStack(spacing: 20) {

            ProgressView()

            Text("Loading...")
                .foregroundStyle(.secondary)

        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.black.opacity(0.05))

    }

}

#Preview {

    LoadingView()

}
