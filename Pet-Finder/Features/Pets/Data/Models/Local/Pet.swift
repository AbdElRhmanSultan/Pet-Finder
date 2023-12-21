//
//  Pet.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 20/12/2023.
//

import Foundation

struct Pet: Identifiable {
    
    let id = UUID().uuidString
    let name: String
    let gender: Gender
    let type: PetsType
    let imageURL: String?
    let address: String
    let petDetailsURL: String?
    let size: Size
    let color: String
    
    var hasImage: Bool { imageURL != nil }
    var hasDetails: Bool { petDetailsURL != nil }
}


extension Pet {
    
    static let placeholder = Pet(name: "cat",
                                 gender: .male,
                                 type: .cat,
                                 imageURL: nil,
                                 address: "Cairo",
                                 petDetailsURL: "https://www.linkedin.com/feed/",
                                 size: .medium,
                                 color: "gray")
    
    
    static let listPlaceholder = [
        Pet(name: "cat",
            gender: .male,
            type: .cat,
            imageURL: nil,
            address: "Cairo",
            petDetailsURL: "www.linkenin.com",
            size: .medium,
            color: "gray"),
        Pet(name: "dog",
            gender: .female,
            type: .dog,
            imageURL: nil,
            address: "Cairo",
            petDetailsURL: "www.linkenin.com",
            size: .medium,
            color: "gray"),
        Pet(name: "horse",
            gender: .male,
            type: .horse,
            imageURL: nil,
            address: "Cairo",
            petDetailsURL: "www.linkenin.com",
            size: .medium,
            color: "gray"),
        Pet(name: "rabbit",
            gender: .female,
            type: .rabbit,
            imageURL: nil,
            address: "Cairo",
            petDetailsURL: "www.linkenin.com",
            size: .medium,
            color: "gray"),
        Pet(name: "bird",
            gender: .male,
            type: .bird,
            imageURL: nil,
            address: "Cairo",
            petDetailsURL: "www.linkenin.com",
            size: .medium,
            color: "gray")
    ]
}
