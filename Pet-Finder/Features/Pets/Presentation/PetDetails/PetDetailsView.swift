//
//  PetDetailsView.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 21/12/2023.
//

import SwiftUI

struct PetDetailsView: View {
    
    @StateObject var viewModel: PetDetailsViewModel
    
    init(pet: Pet) {
        _viewModel = StateObject(wrappedValue: PetDetailsViewModel(pet: pet))
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 32) {
            
            image
                .frame(height: 300)
            
            name
            
            size
            
            color
            
            address
            
            Spacer()
            
            petWebsite
        }
        .padding(32)
    }
    
    @ViewBuilder
    private var image: some View {
        if !viewModel.pet.hasImage {
            getPetPlaceholderImage(pet: viewModel.pet)
                .resizable()
                .aspectRatio(contentMode: .fit)
        }
        else {
            asyncImage
        }
    }
    
    private var asyncImage: some View {
        MyAsyncImage(url: viewModel.pet.imageURL!,
                     size: CGSize(width: 300, height: 300))
        .clipShape(Circle())
    }
    
    private var name: some View {
        
        HStack(spacing: 4) {
            
            Text("Name: ")
            Text(viewModel.pet.name)
        }
        .font(.body)
        .foregroundColor(.Items.textBlack)
    }
    
    private var size: some View {
        
        HStack(spacing: 4) {
            
            Text("Size: ")
            if viewModel.pet.size != nil {
                Text(viewModel.pet.size!.rawValue)
            } else {
                Text("NA")
            }
        }
        .font(.body)
        .foregroundColor(.Items.textBlack)
    }
    
    private var color: some View {
        
        HStack(spacing: 4) {
            
            Text("Color: ")
            Text(viewModel.pet.color)
        }
        .font(.body)
        .foregroundColor(.Items.textBlack)
    }
    
    private var address: some View {
        
        HStack(spacing: 4) {
            
            Text("Address: ")
            Text(viewModel.pet.address)
        }
        .font(.body)
        .foregroundColor(.Items.textBlack)
    }
    
    private var petWebsite: some View {
        NavigationLink {
            WebViewPresenter(pet: viewModel.pet)
        } label: {
            Text("Pets Website")
                .foregroundColor(.Items.textBlack)
                .font(.title)
                .padding(.vertical, 12)
                .frame(maxWidth: .infinity)
                .background(Color.Items.selectedTab)
                .cornerRadius(12)
        }
    }
}

struct PetDetailsView_Previews: PreviewProvider {
    static var previews: some View {
        PetDetailsView(pet: .placeholder)
    }
}
