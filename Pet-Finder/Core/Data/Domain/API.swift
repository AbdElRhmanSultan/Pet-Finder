//
//  API.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 20/12/2023.
//

import Foundation
import Combine

typealias APIDataPublisher = AnyPublisher<Data, APIError>

protocol API {
    var networkManager: NetworkManager { get set }
    func sendAuthorizedAPICall(request: RequestDTO) throws -> APIDataPublisher
}

extension API {
    
    func sendAuthorizedAPICall(request: RequestDTO) throws -> APIDataPublisher {
        /*@Inject*/ var token: Token = .init(token: "")
        return networkManager.sendAPICall(urlRequest: try request.asURLRequest(token: token))
    }
}
