//
//  Inject.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 20/12/2023.
//

import Foundation

@propertyWrapper struct Inject<T> {
    
    var wrappedValue: T
    
    init() {
        self.wrappedValue = DependencyInjector.resolve()
    }
}
