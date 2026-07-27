//
//  HomePage.swift
//  Albatross
//
//  Created by A Avinash Chidambaram on 26/07/26.
//

import SwiftUI

struct HomePage: View {
    let directoryURL: URL
    
    @StateObject var fileBrowserViewModel: FileBrowserViewModel
    
    init(directoryURL: URL){
        _fileBrowserViewModel = StateObject(wrappedValue: FileBrowserFactory.createFileBrowsingViewModel(rootURL: directoryURL))
        self.directoryURL = directoryURL
    }
    var body: some View {
        VStack {
            Text("Hello world the url is \(directoryURL) and subdirs are")
            List(fileBrowserViewModel.currentFileItems) { item in
                VStack {
                    Text(item.name)
                    Text("\(item.dateCreated)")
                    Text("\(item.isDirectory)")
                }
            }
            
        }
        
        
    }
}
