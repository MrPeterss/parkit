//
//  Response.swift
//  All In
//
//  Created by Peter Bidoshi on 4/9/25.
//

import Foundation

// MARK: - Error Responses

struct ErrorResponse: Codable, Error, Equatable {
    let error: String
    let httpCode: Int
}
