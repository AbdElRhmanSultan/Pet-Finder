//
//  FailureView.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 20/12/2023.
//

import SwiftUI

struct FailureView: View {
    
    var body: some View {
        VStack {
            
            Image.failure
                .resizable()
                .aspectRatio(contentMode: .fit)
                .padding(.vertical, 32)
            
            Text("Whoops!")
            
            Spacer()
        }
        .frame(maxWidth: .infinity)
        .background(Color.Items.background)
    }
}

struct FailureView_Previews: PreviewProvider {
    static var previews: some View {
        FailureView()
    }
}
