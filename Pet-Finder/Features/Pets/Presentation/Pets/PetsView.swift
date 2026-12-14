//
//  PetsView.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 20/12/2023.
//

import SwiftUI

struct PetsView: View {
     
    @StateObject var viewModel = PetsViewModel()
    
    var body: some View {
        NavigationView {
            
            VStack {
                filter
                    .disabled(viewModel.loadingState.isLoading)
                
                ScrollView {
                    
                    VStack(spacing: 8) {
                        
                        if viewModel.showList {
                            list
                                .disabled(viewModel.loadingState.isLoading)
                        }
                        
                        if viewModel.canGetMorePage {
                            LazyVStack(spacing: 8) {
                                ProgressView()
                                    .onAppear {
                                        viewModel.getNewOrdersPage()
                                    }
                            }
                        }
                    }
                    .padding(.top, 16)
                    .padding(.bottom)
                }
            }
            .navigationTitle("Pets")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarBackground(Color.Items.selectedTab)
        }
        .onAppear { viewModel.onAppear() }
        .withLoadingState(loadingState: viewModel.loadingState,
                          failureViewClickAction: viewModel.onAppear)
    }
    
    private var filter: some View {
        TabSegmentedControl(selectedIndex: $viewModel.selectedTap,
                            options: viewModel.tabs)
    }
    
    private var list: some View {
        PetsListView(pets: viewModel.pets)
    }
}

struct PetsView_Previews: PreviewProvider {
    static var previews: some View {
        PetsView()
    }
}
