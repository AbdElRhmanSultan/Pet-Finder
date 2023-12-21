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
