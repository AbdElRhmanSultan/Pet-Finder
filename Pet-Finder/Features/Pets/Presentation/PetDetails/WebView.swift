//
//  WebView.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 21/12/2023.
//

import SwiftUI
import WebKit

struct WebView: UIViewRepresentable {
    
    // 1
    let url: URL
    
    // 2
    func makeUIView(context: Context) -> WKWebView {
        return WKWebView()
    }
    
    func updateUIView(_ webView: WKWebView, context: Context) {
        
        let request = URLRequest(url: url)
        webView.load(request)
    }
}

struct WebViewPresenter: View {
    
    var pet: Pet
    
    @State private var isPresentWebView = false
        
        var body: some View {
            
            WebView(url: URL(string: pet.petDetailsURL!)!)
                .ignoresSafeArea()
                .navigationTitle(pet.name)
                .navigationBarTitleDisplayMode(.inline)
            
        }
}
