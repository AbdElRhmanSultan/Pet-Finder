//
//  Pet.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 20/12/2023.
//

import Foundation

struct Pet: Identifiable {
    
    var id = UUID().uuidString
    var name: String
    var gender: Gender?
    var type: PetsType?
    var imageURL: String?
    var address: String
    var petDetailsURL: String?
    var size: Size?
    var color: String
    
    var hasImage: Bool { imageURL != nil }
    var hasDetails: Bool { petDetailsURL != nil }
}


extension Pet {
    
    static let placeholder = Pet(name: "cat",
                                 gender: .male,
                                 type: .cat,
                                 imageURL: nil,
                                 address: "Cairo",
                                 petDetailsURL: "https://www.petfinder.com/cat/ronan-70112590/il/dekalb/tails-humane-society-il241/?referrer_id=33bde86a-6d26-4117-8aa6-8a14bf986163&utm_source=api&utm_medium=partnership&utm_content=33bde86a-6d26-4117-8aa6-8a14bf986163",
                                 size: .medium,
                                 color: "gray")
    
    
    static let listPlaceholder = [
        Pet(name: "cat",
            gender: .male,
            type: .cat,
            imageURL: nil,
            address: "Cairo",
            petDetailsURL: "https://www.petfinder.com/cat/ronan-70112590/il/dekalb/tails-humane-society-il241/?referrer_id=33bde86a-6d26-4117-8aa6-8a14bf986163&utm_source=api&utm_medium=partnership&utm_content=33bde86a-6d26-4117-8aa6-8a14bf986163",
            size: .medium,
            color: "gray"),
        Pet(name: "dog",
            gender: .female,
            type: .dog,
            imageURL: nil,
            address: "Cairo",
            petDetailsURL: "https://www.petfinder.com/cat/ronan-70112590/il/dekalb/tails-humane-society-il241/?referrer_id=33bde86a-6d26-4117-8aa6-8a14bf986163&utm_source=api&utm_medium=partnership&utm_content=33bde86a-6d26-4117-8aa6-8a14bf986163",
            size: .medium,
            color: "gray"),
        Pet(name: "horse",
            gender: .male,
            type: .horse,
            imageURL: nil,
            address: "Cairo",
            petDetailsURL: "https://www.petfinder.com/cat/ronan-70112590/il/dekalb/tails-humane-society-il241/?referrer_id=33bde86a-6d26-4117-8aa6-8a14bf986163&utm_source=api&utm_medium=partnership&utm_content=33bde86a-6d26-4117-8aa6-8a14bf986163",
            size: .medium,
            color: "gray"),
        Pet(name: "rabbit",
            gender: .female,
            type: .rabbit,
            imageURL: nil,
            address: "Cairo",
            petDetailsURL: "https://www.petfinder.com/cat/ronan-70112590/il/dekalb/tails-humane-society-il241/?referrer_id=33bde86a-6d26-4117-8aa6-8a14bf986163&utm_source=api&utm_medium=partnership&utm_content=33bde86a-6d26-4117-8aa6-8a14bf986163",
            size: .medium,
            color: "gray"),
        Pet(name: "bird",
            gender: .male,
            type: .bird,
            imageURL: nil,
            address: "Cairo",
            petDetailsURL: "https://www.petfinder.com/cat/ronan-70112590/il/dekalb/tails-humane-society-il241/?referrer_id=33bde86a-6d26-4117-8aa6-8a14bf986163&utm_source=api&utm_medium=partnership&utm_content=33bde86a-6d26-4117-8aa6-8a14bf986163",
            size: .medium,
            color: "gray")
    ]
}
