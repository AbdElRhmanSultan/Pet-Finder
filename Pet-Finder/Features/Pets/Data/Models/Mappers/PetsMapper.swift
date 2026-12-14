//
//  PetsMapper.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 21/12/2023.
//

import Foundation

extension GetAccessToken {
    
    func toRequestDTO() -> GetAccessTokenRequestDTO {
        
        GetAccessTokenRequestDTO(client_id: clientId, client_secret: clientSecret, grant_type: grantType)
    }
}


extension GetAccessTokenResponseDTO {
    
    func toDomain() -> AccessToken {
        
        AccessToken(tokenType: token_type, expiresIn: expires_in, accessToken: access_token)
    }
}


extension GetPets {
    
    func toRequestDTO() -> GetPetsRequestDTO {
        GetPetsRequestDTO(type: type != nil ? type!.rawValue : nil, page: page)
    }
}


extension GetPetsResponseDTO {
    
    func toDomain() -> GetPetsResult {
        GetPetsResult(pets: animals.toDomain(), canGetMore: pagination.toDomain())
    }
}

extension PaginationResponseDTO {
    
    func toDomain() -> Bool {
        return current_page ?? 0 < total_count ?? 0
    }
}

extension [AnimalResponseDTO] {
    
    func toDomain() -> [Pet] {
        
        var domain: [Pet] = []
        
        for item in self {
            domain.append(item.toDomain())
        }
        
        return domain
    }
}

extension AnimalResponseDTO {
    
    func toDomain() -> Pet {
        
        var pet = Pet(name: name ?? "NA",
                      address: "NA",
                      petDetailsURL: url,
                      color: colors?.primary ?? "NA")
        
        if let size, let size = Size(rawValue: size) {
            pet.size = size
        }
        
        if let gender, let gender = Gender(rawValue: gender.lowercased()) {
            pet.gender = gender
        }
        
        if let type, let type = PetsType(rawValue: type.lowercased()) {
            pet.type = type
        }
        
        if let photos, photos.count > 0 {
            pet.imageURL = photos[0].small ?? photos[0].medium ?? photos[0].large ?? photos[0].full
        }
        
        if let contact, let address = contact.address {
            pet.address = (address.city ?? "")
            pet.address += ", "
            pet.address +=  (address.state ?? "")
            pet.address += ", "
            pet.address += (address.country ?? "")
        }
        
        return pet
    }
}

