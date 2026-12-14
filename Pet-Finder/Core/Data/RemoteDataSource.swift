//
//  RemoteDataSource.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 20/12/2023.
//

import Foundation

protocol RemoteDataSource {
    func mapError(error: Error) -> APIError
}

extension RemoteDataSource {
    
    func mapError(error: Error) -> APIError {
        print("Error in Remote Date Source \(error)")
        if let error = error as? APIError {
            return error
        }
        return APIError.unknown(error: error)
    }
}
