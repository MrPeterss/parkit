//
//  User.swift
//  sample-app
//
//  Created by Peter Bidoshi on 4/18/25.
//

struct User: Codable {

    let id: String
    let email: String
    let firstName: String
    let lastName: String

    enum CodingKeys: String, CodingKey {
        case id, email
        case firstName = "first_name"
        case lastName = "last_name"
    }

}
