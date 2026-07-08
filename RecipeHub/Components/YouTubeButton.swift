//
//  YouTubeButton.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//
import SwiftUI

struct YouTubeButton: View {

    let url: String

    var body: some View {

        if let youtubeURL = URL(string: url) {

            Link(destination: youtubeURL) {

                HStack {

                    Image(systemName: "play.rectangle.fill")

                    Text("Watch on YouTube")

                }
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .frame(height: 55)
                .background(.red)
                .clipShape(RoundedRectangle(cornerRadius: 16))
            }

        }

    }

}
#Preview {
    YouTubeButton(
        url: "https://www.youtube.com"
    )
}
