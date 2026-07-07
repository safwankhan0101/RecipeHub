//
//  DBUser.swift
//  RecipeHub
//
//  Created by Apple Orchard on 07/07/2026.
//

import Foundation

struct DBUser: Codable {

    let userId: String
    let name: String
    let email: String
    let dateCreated: Date

}
