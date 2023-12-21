//
//  PetsRepository.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 21/12/2023.
//

import Foundation
import Combine


class PetsRepository: IPetsRepository {
    
    let petsDataSource: IPetsDataSource
    
    init(petsDataSource: IPetsDataSource) {
        self.petsDataSource = petsDataSource
    }
    
    func getAccessToken(getAccessToken: GetAccessToken) throws -> AnyPublisher<AccessToken, UseCaseError> {
        try petsDataSource.getAccessToken(getAccessToken: getAccessToken)
            .tryMap( { $0.toDomain() } )
            .mapError(mapError)
            .eraseToAnyPublisher()
    }
    
    func getPets(getPets: GetPets) throws -> AnyPublisher<GetPetsResult, UseCaseError> {
        try petsDataSource.getPets(getPets: getPets)
            .tryMap( { $0.toDomain() } )
            .mapError(mapError)
            .eraseToAnyPublisher()
    }
}
