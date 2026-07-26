//
//  PermissionView.swift
//  Albatross
//
//  Created by A Avinash Chidambaram on 26/07/26.
//

import SwiftUI

struct PermissionView: View {
    
    @ObservedObject var permissionViewModel: PermissionViewModel
    
    @State private var showPicker = false
    
    var body: some View {
        Button {
            showPicker = true
        } label: {
            Label("Choose templates directory", systemImage: "folder.circle")
        }
        .fileImporter(isPresented: $showPicker, allowedContentTypes: [.directory]) { result in
            switch result {
            case .success(let success):
                let acess = success.startAccessingSecurityScopedResource()
                if (!acess){
                    return
                }
                permissionViewModel.saveBookmark(directoryURL: success)
                
            case .failure(let failure):
                print(failure)
            }
        }
    }
}

#Preview {
    PermissionView(permissionViewModel: PermissionViewModel())
}
