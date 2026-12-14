//
//  GetAccessTokenRequestDTO.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 21/12/2023.
//

import Foundation
import Alamofire

class GetAccessTokenRequestDTO: RequestDTO {
    
    var endPoint: APIEndPoint { .getAccessToken }
    var method: HTTPMethod { .post }
    
    var client_id: String
    var client_secret: String
    var grant_type: String
    
    init(client_id: String, client_secret: String, grant_type: String) {
        self.client_id = client_id
        self.client_secret = client_secret
        self.grant_type = grant_type
    }
}
