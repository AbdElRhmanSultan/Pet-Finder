//
//  RequestDTO.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 20/12/2023.
//

import Foundation
import Alamofire

protocol RequestDTO: Codable, URLRequestConvertible {
    var method: HTTPMethod { get }
    var endPoint: APIEndPoint { get }
    var url: String { get }
    var parameters: Parameters? { get }
}

extension RequestDTO {
    
    var method: HTTPMethod { .get }
    
    var url: String {
        MainCloudConfig.cloudUrl.apiUrl + endPoint.rawValue
    }
    
    var parameters: Parameters? { nil }
    
    func asURLRequest() throws -> URLRequest {
        try asURLRequest(token: nil)
    }
    
    func asURLRequest(token: Token? = nil) throws -> URLRequest {
        let url = try url.asURL().withParameters(parameters: parameters)
        var urlRequest = URLRequest(url: url)
        
        urlRequest.method = method
        urlRequest.headers = makeHTTPHeaders(token: token)
        
        if method != .get {
            if let jsonData = try? JSONEncoder().encode(self) {
                urlRequest.httpBody = jsonData
            }
        }
        
        return urlRequest
    }
    
    func asURLRequest(token: Token? = nil, array: [String]) throws -> URLRequest {
        let url = try url.asURL().withParameters(parameters: parameters)
        var urlRequest = URLRequest(url: url)
        
        urlRequest.method = method
        urlRequest.headers = makeHTTPHeaders(token: token)
        
        if method != .get {
            if let jsonData = try? JSONEncoder().encode(array) {
                urlRequest.httpBody = jsonData
            }
        }
        
        return urlRequest
    }
    
    func asURLRequest(token: Token? = nil, code: String) throws -> URLRequest {
        let url = try url.asURL().withParameters(parameters: parameters)
        var urlRequest = URLRequest(url: url)
        
        urlRequest.method = method
        urlRequest.headers = makeHTTPHeaders(token: token)
        
        if method != .get {
            if let jsonData = try? JSONEncoder().encode(code) {
                urlRequest.httpBody = jsonData
            }
        }
        
        return urlRequest
    }
    
    func asUploadURLRequest(token: Token? = nil) throws -> URLRequest {
        let url = try url.asURL().withParameters(parameters: parameters)
        var urlRequest = URLRequest(url: url)
        
        urlRequest.method = method
        urlRequest.headers = makeHTTPHeaders(token: token, contentType: .multipartFormData)
        
        return urlRequest
    }
    
    private func makeHTTPHeaders(token: Token?, contentType: ContentType = .json)-> HTTPHeaders {
        var httpHeaders = HTTPHeaders()
        
        httpHeaders.add(HTTPHeader.contentType(contentType.rawValue))
        if let token = token {
            httpHeaders.add(HTTPHeader.authorization(bearerToken: token.token))
        }
        return httpHeaders
    }
}

extension URL {
    
    func withParameters(parameters: Parameters?) -> URL {
        guard var urlComponents = URLComponents(string: absoluteString), let parameters = parameters else { return absoluteURL }
        
        var queryItems: [URLQueryItem] = []
        for parameter in parameters {
            let value = String(describing: parameter.value)
            let valuePercentEncoded = value.addingPercentEncoding(withAllowedCharacters: .afURLQueryAllowed)!
            queryItems.append(URLQueryItem(name: parameter.key, value: valuePercentEncoded))
        }
        
        urlComponents.percentEncodedQueryItems = queryItems
        
        guard let url = urlComponents.url else { return absoluteURL }
        return url
    }
}
