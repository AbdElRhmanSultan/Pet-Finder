//
//  ListView.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 20/12/2023.
//

import Foundation
import SwiftUI

struct ListView<T, Content: View>: View {
    
    var dataArray: [T] = []
    var noDataMessage = "No Data"
    var noDataSubMessage = ""
    var noDataImage = Image.noData
    var content: () -> Content
    
    var body: some View {
        if dataArray.isEmpty {
            VStack(spacing: 0) {
                
                noDataImage
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .padding(.vertical, 32)
                    .padding(.horizontal, 32)
                
                Text(noDataMessage)
                    .font(.title)
                    .foregroundColor(.Items.textBlack)
                    .multilineTextAlignment(.center)
                
                if !noDataSubMessage.isEmpty {
                    
                    Text(noDataSubMessage)
                        .font(.title3)
                        .foregroundColor(.Items.textBlack)
                        .multilineTextAlignment(.center)
                        .padding(.top, 16)
                }
            }
            .frame(maxWidth: .infinity)
            .background(Color.clear)
        }
        else {
            content()
        }
    }
}

struct ListView_Previews: PreviewProvider {
    static var previews: some View {
        ListView(dataArray: [String](), noDataMessage: "no data") {
            VStack {
                
            }
        }
    }
}
