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
    
    @Published var pets: [Pet] = Pet.listPlaceholder
    
    @Published var selectedTap = 0 {
        didSet {
            filter = PitsFilter(rawValue: selectedTap) ?? .all
        }
    }
    
    @Published var loadingState: LoadingState = .loaded
    
    @Published var canGetMorePage = false
    
    @Inject var getAccessTokenUseCase: GetAccessTokenUseCase
    
    var allPets = Pet.listPlaceholder
    
    var tabs = ["All", "Cat", "Dog", "Bird", "Horse", "Rabbit"]
    
    var filter: PitsFilter = .all {
        
        didSet {
            onFilterChanged()
        }
    }
    
    private var cancellable = Set<AnyCancellable>()
    
    func onAppear() {
        getAccessToken()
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
        print(result.accessToken)
    }
}

extension PetsViewModel: UseCaseViewModel {
    
    func handleUseCaseFailure(error: Error) {
        loadingState = .failed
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
