//
//  UseCaseViewModel.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 21/12/2023.
//

import Foundation
import Combine

protocol UseCaseViewModel: ObservableObject {
    
    func handleUseCaseCompletion(completion: Subscribers.Completion<UseCaseError>)
    
    func handleUseCaseFinished()
    
    func handleUseCaseFailure(error: Error)
}

extension UseCaseViewModel {
    
    func handleUseCaseCompletion(completion: Subscribers.Completion<UseCaseError>) {
        switch completion {
        case .finished:
            handleUseCaseFinished()
            break
        case .failure(let error):
            print("Error: \(error)")
            handleUseCaseFailure(error: error)
        }
    }
    
    func handleUseCaseFinished() {
        
    }
}
