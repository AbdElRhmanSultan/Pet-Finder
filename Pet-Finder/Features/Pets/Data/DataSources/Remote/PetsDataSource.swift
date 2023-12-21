//
//  PetsDataSource.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 21/12/2023.
//

import Foundation
import Alamofire
import Combine


protocol IPetsDataSource {
    func getAccessToken(getAccessToken: GetAccessToken) throws -> AnyPublisher<GetAccessTokenResponseDTO, APIError>
    
    func getPets(getPets: GetPets) throws -> AnyPublisher<GetPetsResponseDTO, APIError>
}

class PetsDataSource: IPetsDataSource, RemoteDataSource {
    
    let api: IPetsAPI
    
    init(api: IPetsAPI) {
        self.api = api
    }
    
    func getAccessToken(getAccessToken: GetAccessToken) throws -> AnyPublisher<GetAccessTokenResponseDTO, APIError> {
        try api.getAccessTokenRequest(request: getAccessToken.toRequestDTO())
            .decode(type: GetAccessTokenResponseDTO.self, decoder: JSONDecoder())
            .mapError(mapError)
            .eraseToAnyPublisher()
    }
    
    func getPets(getPets: GetPets) throws -> AnyPublisher<GetPetsResponseDTO, APIError> {
        try api.getPetsRequest(request: getPets.toRequestDTO())
            .decode(type: GetPetsResponseDTO.self, decoder: JSONDecoder())
            .mapError(mapError)
            .eraseToAnyPublisher()
    }
}
