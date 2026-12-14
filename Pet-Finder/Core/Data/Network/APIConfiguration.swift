//
//  APIConfiguration.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 20/12/2023.
//

import Foundation
import SwiftUI

enum MainCloudConfig: String {
    case cloudUrl = "https://api.petfinder.com"
    
    var apiUrl: String {
        self.rawValue + "/v2"
    }
    
}

enum APIEndPoint: String {
    case empty = "/"
    
    case getAccessToken = "/oauth2/token"
    case getPets = "/animals"

}

enum ContentType: String {
    case json = "application/json"
    case multipartFormData = "multipart/form-data"
}
