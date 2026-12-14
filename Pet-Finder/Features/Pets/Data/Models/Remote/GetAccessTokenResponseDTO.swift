//
//  GetAccessTokenResponseDTO.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 21/12/2023.
//

import Foundation

class GetAccessTokenResponseDTO: Codable {
    let token_type: String
    let expires_in: Int
    let access_token: String
}
