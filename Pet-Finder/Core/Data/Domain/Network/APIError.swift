//
//  APIError.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 20/12/2023.
//

import Foundation

enum APIError: Error {
    case badRequest, unauthorized, forbidden, notFound, internalServerError
    case emptyResponse, emptyData
    case unknown(error: Error)
}
