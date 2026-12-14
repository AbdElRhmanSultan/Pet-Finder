//
//  PetsViewModel.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 20/12/2023.
//

import Foundation
import Combine

typealias SelectPetAction = ((Pet) -> Void)?
class PetsViewModel: ObservableObject {
    
    @Published var pets: [Pet] = []
    
    @Published var selectedTap = 0 {
        didSet {
            filter = PitsFilter(rawValue: selectedTap) ?? .all
        }
    }
    
    @Published var loadingState: LoadingState = .loaded
    
    @Published var canGetMorePage = false
    
    @Inject var getAccessTokenUseCase: GetAccessTokenUseCase
    @Inject var getPetsUseCase: GetPetsUseCase
    
    var allPets = Pet.listPlaceholder
    
    var tabs = ["All", "Cat", "Dog", "Bird", "Horse", "Rabbit"]
    
    var filter: PitsFilter = .all {
        
        didSet {
            onFilterChanged()
        }
    }
    
    var pageNumber = 1
    
    private var cancellable = Set<AnyCancellable>()
    
    var showList: Bool { !loadingState.isLoading || !pets.isEmpty }
    
    func onAppear() {
        if token == nil {
            getAccessToken()
        } else {
            getPets()
        }
    }
    
    func getNewOrdersPage() {
        pageNumber += 1
        getPets()
    }
}

extension PetsViewModel {
    private func onFilterChanged() {
        pageNumber = 1
        pets = []
        getPets()
    }
}

extension PetsViewModel {
    
    func getAccessToken() {
        do {
            loadingState = .loading
            try getAccessTokenUseCase.execute(with: GetAccessToken())
                .sink(receiveCompletion: handleUseCaseCompletion,
                      receiveValue: configureResultData)
                .store(in: &cancellable)
        }
        catch {
            loadingState = .failed
        }
    }
    
    private func configureResultData(result: AccessToken) {
        loadingState = .loaded
        token = Token(token: result.accessToken)
        getPets()
    }
}

extension PetsViewModel: UseCaseViewModel {
    
    func handleUseCaseFailure(error: Error) {
        if token == nil {
            getAccessToken()
        } else {
            loadingState = .failed
        }
    }
}

extension PetsViewModel {
    func getPets() {
        do {
            
            if loadingState.isLoading {
                return
            }
            
            loadingState = .loading
            canGetMorePage = false
            
            let filterType = PetsType(rawValue: filter.filterName.rawValue.lowercased())
            
            try getPetsUseCase.execute(with: GetPets(type: filter == .all ? nil : filterType, page: pageNumber))
                .sink(receiveCompletion: handleUseCaseCompletion,
                      receiveValue: configureGetPetsResultData)
                .store(in: &cancellable)
        }
        catch {
            loadingState = .failed
        }
    }
    
    private func configureGetPetsResultData(result: GetPetsResult) {
        loadingState = .loaded
        
        pets.append(contentsOf: result.pets)
        
        canGetMorePage = result.canGetMore
    }
}
