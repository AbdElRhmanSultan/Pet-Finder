//
//  DomainWrapper.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 20/12/2023.
//

import Foundation

struct DomainWrapper<T> {
    
    var status: Int
    var message: String
    var data: T?
    
    var isSuccess: Bool { status == 200 }
}
