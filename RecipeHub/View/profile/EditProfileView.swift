//
//  EditProfileView.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//

import SwiftUI

struct EditProfileView: View {

    @State var user: UserProfile

    var body: some View {

        Form {

            TextField("Name", text: $user.name)

            Text(user.email)

        }
        .navigationTitle("Edit Profile")

    }

}

#Preview {

    EditProfileView(
        user: UserProfile(
            id: "1",
            name: "Apple Orchard",
            email: "apple@test.com",
            photoURL: nil,
            joinedDate: .now
        )
    )

}
