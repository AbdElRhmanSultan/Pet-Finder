//
//  View+OptionalAnimation.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 20/12/2023.
//

import SwiftUI

public func withOptionalAnimation<Result>(_ animation: Animation? = .default, _ body: () throws -> Result) rethrows -> Result {
    if UIAccessibility.isReduceMotionEnabled {
        return try body()
    }
    else {
        return try withAnimation(animation, body)
    }
}
