//
//  NetworkManager.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 20/12/2023.
//

import Foundation
import Alamofire

class NetworkManager {
    
    private let alamofireManager = AF
    
    func sendAPICall(urlRequest: URLRequest) -> APIDataPublisher {
        sendAlamofireAPICall(urlRequest: urlRequest)
    }
    
    private func sendAlamofireAPICall(urlRequest: URLRequest) -> APIDataPublisher {
        var body = ""
        if let data = urlRequest.httpBody, let dataString = String(data: data, encoding: .utf8) {
            body = dataString
            print("Request body:\n\(body)")
        }
        
        return alamofireManager.request(urlRequest)
            .validate()
            .publishData()
            .subscribe(on: DispatchQueue.global(qos: .default))
            .tryMap { try self.handleURLResponse(output: $0) }
            .mapError { error in
                print("Error in Network Manager \(error)")
                if let error = error as? APIError {
                    return error
                }
                return APIError.unknown(error: error)
            }
            .receive(on: DispatchQueue.main)
            .eraseToAnyPublisher()
    }
    
    private func handleURLResponse(output: DataResponsePublisher<Data>.Output) throws -> Data {
        guard let response = output.response else { throw APIError.emptyResponse }
        
        let message = "Duration: \(output.metrics?.taskInterval.duration.rounded() ?? -1) seconds"
        print(message)
        
        try handleStatusCode(statusCode: response.statusCode)
        
        guard let data = output.data else { throw APIError.emptyData }
        
        return data
    }
    
    private func handleStatusCode(statusCode: Int) throws {
        switch statusCode {
        case 400:
            throw APIError.badRequest
        case 401:
            token = nil
            throw APIError.unauthorized
        case 403:
            throw APIError.forbidden
        case 404:
            throw APIError.notFound
        case 500:
            throw APIError.internalServerError
        case 200...300:
            break
        default:
            break
        }
    }
}

