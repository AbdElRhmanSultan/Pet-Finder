//
//  PitsFilter.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 20/12/2023.
//

import Foundation

enum PitFilter: String {
    case all = "All"
    case cat = "Cat"
    case dog = "Dog"
    case bird = "Bird"
    case horse = "Horse"
    case rabbit = "Rabbit"
}

enum PitsFilter: Int {
    case all
    case cat
    case dog
    case bird
    case horse
    case rabbit
    
    var filterName: PitFilter {
        switch self {
        case .all:
            return .all
        case .cat:
            return .cat
        case .dog:
            return .dog
        case .bird:
            return .bird
        case .horse:
            return .horse
        case .rabbit:
            return .rabbit
        }
    }
}
