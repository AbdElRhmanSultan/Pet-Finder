//
//  PetsListView.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 20/12/2023.
//

import SwiftUI

struct PetsListView: View {
    
    var pets: [Pet]
    
    var selectAction: SelectPetAction = nil
    
    var body: some View {
        ListView(dataArray: pets) {
            list
        }
    }
    
    private var list: some View {
        VStack(spacing: 16) {
            ForEach(pets) { pet in
                NavigationLink {
                    PetDetailsView(pet: pet)
                } label: {
                    PetCellView(pet: pet)
                }
            }
        }
    }
}

struct PetsListView_Previews: PreviewProvider {
    static var previews: some View {
        PetsListView(pets: Pet.listPlaceholder)
    }
}
