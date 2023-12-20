//
//  ResponseDTO.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 20/12/2023.
//

import Foundation

class ResponseDTO<T: Codable>: Codable {
    
    var status: Int
    var message: String
    var data: T?
    
    func toDomainWrapper<DataType>(with data: DataType?) -> DomainWrapper<DataType> {
        return DomainWrapper(status: status,
                             message: message,
                             data: data)
    }
}
