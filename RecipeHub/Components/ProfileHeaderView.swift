//
//  ProfileHeaderView.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//

import SwiftUI

struct ProfileHeaderView: View {

    let user: UserProfile

    var body: some View {

        VStack(spacing: 15) {

            AsyncImage(url: URL(string: user.photoURL ?? "")) { image in

                image
                    .resizable()

            } placeholder: {

                Image(systemName: "person.circle.fill")
                    .resizable()

            }
            .frame(width: 120, height: 120)
            .clipShape(Circle())

            Text(user.name)
                .font(.title.bold())

            Text(user.email)
                .foregroundStyle(.secondary)

        }

    }

}
#Preview {
    ProfileHeaderView(
        user: UserProfile(
            id: "1",
            name: "Rashid Khan",
            email: "rashid@gmail.com",
            photoURL: nil,
            joinedDate: .now
        )
    )
}
