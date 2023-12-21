//
//  PetCellView.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 20/12/2023.
//

import SwiftUI

struct PetCellView: View {
    
    let pet: Pet
    
    var body: some View {
        
        VStack {
            
            HStack(spacing: 20) {
                image
                    .frame(width: 100, height: 100)
                
                VStack(alignment: .leading, spacing: 20) {
                    
                    name
                    gender
                    type
                }
                
                Spacer()
            }
            .padding(16)
        }
        .border(.black)
        .padding(.horizontal, 12)
        
    }
    
    @ViewBuilder
    private var image: some View {
        if !pet.hasImage {
            getPetPlaceholderImage(pet: pet)
                .resizable()
                .aspectRatio(contentMode: .fit)
        }
        else {
            asyncImage
        }
    }
    
    private var asyncImage: some View {
        MyAsyncImage(url: pet.imageURL!,
                     size: CGSize(width: 43, height: 43))
        .clipShape(Circle())
    }
    
    private var name: some View {
        
        HStack(spacing: 4) {
            
            Text("Name: ")
            Text(pet.name)
        }
        .font(.body)
        .foregroundColor(.Items.textBlack)
    }
    
    private var gender: some View {
        
        HStack(spacing: 4) {
            
            Text("Gender: ")
            Text(pet.gender.rawValue)
        }
        .font(.body)
        .foregroundColor(.Items.textBlack)
    }
    
    private var type: some View {
        
        HStack(spacing: 4) {
            
            Text("Type: ")
            Text(pet.type.rawValue)
        }
        .font(.body)
        .foregroundColor(.Items.textBlack)
    }
}

struct PetCellView_Previews: PreviewProvider {
    static var previews: some View {
        PetCellView(pet: .placeholder)
    }
}
