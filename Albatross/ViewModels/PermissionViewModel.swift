//
//  PermissionViewModel.swift
//  Albatross
//
//  Created by A Avinash Chidambaram on 26/07/26.
//
import Foundation

public enum PermissionStatus: Equatable {
    case granted(URL)
    case rejected
}


class PermissionViewModel: ObservableObject {
    @Published var permissionStatus: PermissionStatus = .rejected
    @Published var rootURL: URL? = nil
    private let bookmarkKey = "Directory Bookmark"
    init(){
        checkForExistingBookmark()
    }
    
    deinit {
        if case .granted(let url) = permissionStatus {
            url.stopAccessingSecurityScopedResource()
        }
        print("deinit has happened!!!")
    }
    
    func checkForExistingBookmark(){
        guard let data = UserDefaults.standard.value(forKey: bookmarkKey) as? Data else {
            permissionStatus = .rejected
            return
        }
        
        var isStale = false
        do {
            let directoryURL = try URL(resolvingBookmarkData: data, options: [.withSecurityScope], bookmarkDataIsStale: &isStale)
            
            if isStale {
                permissionStatus = .rejected
                return
            }
            
            guard directoryURL.startAccessingSecurityScopedResource() else {
                permissionStatus = .rejected
                return
            }
            
            
            self.rootURL = directoryURL
            permissionStatus = .granted(directoryURL)
            print("found the url in user defaults")
            
        } catch {
            permissionStatus = .rejected
            print("the error checking for bookmarks is \(error)")
        }
    }
    
    func saveBookmark(directoryURL: URL){
        print("recieved url in view model as \(directoryURL)")
        if case .granted(let oldURL) = permissionStatus {
            oldURL.stopAccessingSecurityScopedResource()
        }
        do {
            let directoryData = try directoryURL.bookmarkData(options: [.withSecurityScope], includingResourceValuesForKeys: nil ,relativeTo: nil)
            UserDefaults.standard.set(directoryData, forKey: bookmarkKey)
            self.rootURL = directoryURL
            permissionStatus = .granted(directoryURL)
        } catch {
            print("error is \(error)")
            permissionStatus = .rejected
        }
        
    }
}
