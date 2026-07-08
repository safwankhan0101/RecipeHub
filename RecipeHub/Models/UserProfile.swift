//
//  UserProfile.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//

import Foundation

struct UserProfile: Codable {

    let id: String

    var name: String

    var email: String

    var photoURL: String?

    var joinedDate: Date

}
