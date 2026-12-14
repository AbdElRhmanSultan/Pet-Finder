//
//  View+LoadingState.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 20/12/2023.
//

import SwiftUI

struct LoadingViewModifier: ViewModifier {
    
    var loadingState: LoadingState
    
    var failureViewClickAction: EmptyAction
    
    func body(content: Content) -> some View {
        ZStack {
            
            content
            
            if loadingState.isLoading {
                LoadingView()
            }
            else if loadingState == .failed {
                FailureView()
                    .onTapGesture {
                        failureViewClickAction?()
                    }
            }
        }
    }
}

extension View {
    
    func withLoadingState(loadingState: LoadingState = .loaded, failureViewClickAction: EmptyAction = nil) -> some View {
        ModifiedContent(content: self, modifier: LoadingViewModifier(loadingState: loadingState, failureViewClickAction: failureViewClickAction))
    }
}
