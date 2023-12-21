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
}
