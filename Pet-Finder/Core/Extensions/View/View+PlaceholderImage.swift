//
//  View+PlaceholderImage.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 21/12/2023.
//

import SwiftUI

extension View {
    
    func getPetPlaceholderImage(pet: Pet) -> Image {
        
        switch pet.type {
            
        case .cat: return .catPlaceholder
            
        case .horse: return .horsePlaceholder
            
        case .dog: return .dogPlaceholder
            
        case .bird: return . birdPlaceholder
            
        case .rabbit: return .rabbitPlaceholder
            
        }
    }
}
