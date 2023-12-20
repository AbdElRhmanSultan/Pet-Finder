//
//  LoadingView.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 20/12/2023.
//

import SwiftUI

struct LoadingView: View {
    
    var body: some View {
        ZStack {
            
            Color.gray.opacity(0.3)
                .ignoresSafeArea()
            
            ProgressView()
                .scaleEffect(2)
        }
    }
}

struct LoadingView_Previews: PreviewProvider {
    static var previews: some View {
        LoadingView()
    }
}
