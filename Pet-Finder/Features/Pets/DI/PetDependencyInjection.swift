//
//  PetDependencyInjection.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 20/12/2023.
//

import Foundation

struct PetDependencyInjection {
    
    let networkManager: NetworkManager
    
    init(networkManager: NetworkManager) {
        
        self.networkManager = networkManager
        
        initializeDependencies()
    }
    
    private func initializeDependencies() {
        
    }
}
