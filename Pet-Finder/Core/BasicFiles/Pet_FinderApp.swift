//
//  Pet_FinderApp.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 20/12/2023.
//

import SwiftUI

@main
struct Pet_FinderApp: App {
    
    init() {
        initializeDependencies()
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

extension Pet_FinderApp {
    
    private func initializeDependencies() {
        _ = DependencyManager.main
    }
}
