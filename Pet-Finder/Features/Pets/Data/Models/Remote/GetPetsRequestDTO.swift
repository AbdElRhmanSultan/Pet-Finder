//
//  GetPetsRequestDTO.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 21/12/2023.
//

import Foundation
import Alamofire

class GetPetsRequestDTO: RequestDTO {
    
    var endPoint: APIEndPoint { .getPets }
    
    var parameters: Parameters? { [
        CodingKeys.type.stringValue : type ?? "",
        CodingKeys.page.stringValue : page
    ] }
    
    var type: String?
    var page: Int
    
    init(type: String?, page: Int) {
        self.type = type
        self.page = page
    }
    
}
