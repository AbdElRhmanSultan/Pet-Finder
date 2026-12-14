//
//  IPetsRepository.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 21/12/2023.
//

import Foundation
import Combine

protocol IPetsRepository: Repository {
    func getAccessToken(getAccessToken: GetAccessToken) throws -> AnyPublisher<AccessToken, UseCaseError>
    
    func getPets(getPets: GetPets) throws -> AnyPublisher<GetPetsResult, UseCaseError>
}
