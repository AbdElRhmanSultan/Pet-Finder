//
//  Clear.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 20/12/2023.
//

import Foundation

@propertyWrapper struct Clear<T> {
    var wrappedValue: T
    
    init() {
        self.wrappedValue = DependencyInjector.resolve()
        DependencyInjector.clear(dependency: wrappedValue)
        //print("Cleared ->", self.wrappedValue)
    }
}
