//
//  GetPetsUseCase.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 21/12/2023.
//

import Foundation
import Combine

class GetPetsUseCase {
    
    var repository: IPetsRepository
    
    init(repository: IPetsRepository) {
        self.repository = repository
    }
    
    func execute(with getPets: GetPets) throws -> AnyPublisher<GetPetsResult, UseCaseError> {
        try repository.getPets(getPets: getPets)
    }
    
}
