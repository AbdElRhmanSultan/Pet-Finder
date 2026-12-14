//
//  DependencyManager.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 20/12/2023.
//

import Foundation

struct DependencyManager {
    
    static let main = DependencyManager()
    
    let networkManager = NetworkManager()
    
    
    private init() {
        initializeDependencies()
    }
    
    private func initializeDependencies() {
        _ = PetDependencyInjection(networkManager: networkManager)
    }
    
}
