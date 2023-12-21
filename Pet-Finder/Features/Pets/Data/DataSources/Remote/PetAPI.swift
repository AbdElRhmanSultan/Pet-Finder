//
//  PetAPI.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 21/12/2023.
//

import Foundation
import Combine

protocol IPetsAPI: API {
    func getAccessTokenRequest(request: GetAccessTokenRequestDTO) throws -> AnyPublisher<Data, APIError>
    
    func getPetsRequest(request: GetPetsRequestDTO) throws -> AnyPublisher<Data, APIError>
}


class PetsAPI: IPetsAPI {
    
    var networkManager: NetworkManager
    
    init(networkManager: NetworkManager) {
        self.networkManager = networkManager
    }
    
    func getAccessTokenRequest(request: GetAccessTokenRequestDTO) throws -> AnyPublisher<Data, APIError> {
        try sendAuthorizedAPICall(request: request)
    }
    
    func getPetsRequest(request: GetPetsRequestDTO) throws -> AnyPublisher<Data, APIError> {
        try sendAuthorizedAPICall(request: request)
    }
}
