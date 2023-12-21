//
//  GetAccessTokenUseCase.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 21/12/2023.
//

import Foundation
import Combine

class GetAccessTokenUseCase {
    
    var repository: IPetsRepository
    
    init(repository: IPetsRepository) {
        self.repository = repository
    }
    
    func execute(with getAccessToken: GetAccessToken) throws -> AnyPublisher<AccessToken, UseCaseError> {
        try repository.getAccessToken(getAccessToken: getAccessToken)
    }
    
}
