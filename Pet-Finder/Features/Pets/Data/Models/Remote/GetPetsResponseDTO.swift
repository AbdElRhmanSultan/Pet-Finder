//
//  GetPetsResponseDTO.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 21/12/2023.
//

import Foundation


class GetPetsResponseDTO: Codable {
    
    let animals: [AnimalResponseDTO]
    let pagination: PaginationResponseDTO
}

class AnimalResponseDTO: Codable {
    let id: Int
    let name: String?
    let url: String?
    let type: String?
    let colors: ColorsResponseDTO?
    let age: String?
    let gender: String?
    let size: String?
    let photos: [PhotosResponseDTO]?
    let contact: ContentResponseDTO?
}

class ColorsResponseDTO: Codable {
    let primary, secondary: String?
}

class PhotosResponseDTO: Codable {
    let small: String?
    let medium: String?
    let large: String?
    let full: String?
}

class ContentResponseDTO: Codable {
    let email, phone: String?
    let address: AddressResponseDTO?
}

class AddressResponseDTO: Codable {
    let address1: String?
    let address2: String?
    let city: String?
    let state: String?
    let postcode: String?
    let country: String?
}

class PaginationResponseDTO: Codable {
    let count_per_page, total_count, current_page, total_pages: Int?
    let _links: LinksResponseDTO?
}

// MARK: - Links
class LinksResponseDTO: Codable {
    let previous, next: NextResponseDTO?
}

// MARK: - Next
class NextResponseDTO: Codable {
    let href: String?
}
