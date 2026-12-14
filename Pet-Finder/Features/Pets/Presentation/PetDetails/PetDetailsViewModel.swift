//
//  PetDetailsViewModel.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 21/12/2023.
//

import Foundation

class PetDetailsViewModel: ObservableObject {
    
    @Published var pet: Pet
    
    init(pet: Pet) {
        self.pet = pet
    }
    
    func onPetWebsiteClick() {
        print("onPetWebsiteClick")
    }
}
