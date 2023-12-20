//
//  PetsViewModel.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 20/12/2023.
//

import Foundation

typealias SelectPetAction = ((Pet) -> Void)?
class PetsViewModel: ObservableObject {
    
    @Published var pets: [Pet] = Pet.listPlaceholder
    
    @Published var selectedTap = 0 {
        didSet {
            filter = PitsFilter(rawValue: selectedTap) ?? .all
        }
    }
    
    @Published var canGetMorePage = false
    
    var allPets = Pet.listPlaceholder
    
    var tabs = ["All", "Cat", "Dog", "Bird", "Horse", "Rabbit"]
    
    var filter: PitsFilter = .all {
        
        didSet {
            onFilterChanged()
        }
    }
    
    func onPetSelected(pet: Pet) {
        print("onPetSelected")
        print(pet.name)
    }
    
    func getNewOrdersPage() {
        print("getNewOrdersPage")
    }
}

extension PetsViewModel {
    private func onFilterChanged() {
        print("onFilterChanged")
        pets = filter == .all ? allPets : allPets.filter({ pet in
            pet.type.rawValue == filter.filterName.rawValue.lowercased()
        })
    }
}
