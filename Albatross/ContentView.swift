//
//  ContentView.swift
//  Albatross
//
//  Created by A Avinash Chidambaram on 26/07/26.
//

import SwiftUI

struct ContentView: View {
    
    @EnvironmentObject var permissionViewModel: PermissionViewModel
    var body: some View {
        
        switch permissionViewModel.permissionStatus {
        case .granted (let directory):
            HomePage(directoryURL: directory)
        case .rejected:
            PermissionView(permissionViewModel: permissionViewModel)
        }
    }
}

#Preview {
    ContentView()
}
