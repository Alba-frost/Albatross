//
//  AlbatrossApp.swift
//  Albatross
//
//  Created by A Avinash Chidambaram on 26/07/26.
//

import SwiftUI

@main
struct AlbatrossApp: App {
    @StateObject private var permissionViewModel = PermissionViewModel()
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(permissionViewModel)
        }
    }
}
