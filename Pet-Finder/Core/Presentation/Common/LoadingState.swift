//
//  LoadingState.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 20/12/2023.
//

import Foundation

enum LoadingState {
    
    case loading
    case loaded
    case failed
    
    var isLoading: Bool {
        self == .loading
    }
}
