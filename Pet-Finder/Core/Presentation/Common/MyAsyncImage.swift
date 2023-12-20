//
//  MyAsyncImage.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 20/12/2023.
//

import SwiftUI

struct MyAsyncImage: View {
    
    var url: String
    
    var size: CGSize
    
    var contentMode: ContentMode
    
    @Binding var image: Image?
    
    @State var shouldDownloadImage: Bool = false
    
    init(url: String, size: CGSize, contentMode: ContentMode = .fill, image:  Binding<Image?> = .constant(.catPlaceholder)) {
        self.url = url
        self.size = size
        self.contentMode = contentMode
        self._image = image
    }
    
    var body: some View {
        if shouldDownloadImage {
            imageBody
        }
        else {
            imageBody
        }
    }
    
    var imageBody: some View {
        AsyncImage(url: URL(string: url),
                   content: { phase in
            switch phase {
            case .empty:
                
                emptyImage
                
            case .success(let image):
                
                image
                    .resizable()
                    .aspectRatio(contentMode: contentMode)
                    .frame(width: size.width, height: size.height)
                    .clipped()
                    .onAppear {
                        self.image = image
                    }
                
            case .failure(let error as NSError):
                
                failureImage
                    .onAppear {
                        if error.code == -999 {
                            shouldDownloadImage.toggle()
                        }
                    }
                
            @unknown default:
                failureImage
            }
        })
        .frame(width: size.width, height: size.height)
    }
    
    var emptyImage: some View {
        ZStack {
            Color.gray
                .opacity(0.1)
            
            ProgressView()
        }
    }
    
    var failureImage: some View {
        ZStack {
            Color.gray
                .opacity(0.1)
            
            Image.questionMark
                .font(.title)
                .foregroundColor(.Items.textBlack)
        }
    }
}

struct MyAsyncImage_Previews: PreviewProvider {
    static var previews: some View {
        MyAsyncImage(url: "https://picsum.photos/200", size: CGSize(width: 200, height: 200))
    }
}
