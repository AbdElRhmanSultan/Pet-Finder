//
//  Repository.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 20/12/2023.
//

import Foundation
import Combine

typealias DomainBoolPublisher = AnyPublisher<DomainWrapper<Bool>, UseCaseError>
typealias DomainStringPublisher = AnyPublisher<DomainWrapper<String>, UseCaseError>

protocol Repository {
    func mapAPIError(error: APIError) -> UseCaseError
    func mapError(error: Error) -> UseCaseError
}

extension Repository {
    
    func mapAPIError(error: APIError) -> UseCaseError {
        print("Error in Repository \(error)")
        return UseCaseError.networkError(apiError: error, message: "No message")
    }
    
    func mapError(error: Error) -> UseCaseError {
        print("Error in Repository \(error)")
        if let error = error as? APIError {
            return UseCaseError.networkError(apiError: error, message: "No message")
        }
        if let error = error as? UseCaseError {
            return error
        }
        return UseCaseError.unknown(error: error, message: "No message")
    }
    
    func eraseToDomainBoolPublisher<T>(publisher: AnyPublisher<ResponseDTO<T>, APIError>) -> DomainBoolPublisher {
        
        publisher
            .map { $0.toDomainWrapper(with: true) }
            .mapError(mapAPIError)
            .eraseToAnyPublisher()
    }
}
