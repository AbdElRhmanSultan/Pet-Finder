//
//  UseCaseError.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 20/12/2023.
//

import Foundation

enum UseCaseError: Error {
    case networkError(apiError: APIError, message: String)
    case decodingError(message: String)
    case unknown(error: Error, message: String)
}
