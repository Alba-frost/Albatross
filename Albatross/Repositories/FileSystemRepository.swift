//
//  FileSystemRepository.swift
//  Albatross
//
//  Created by A Avinash Chidambaram on 27/07/26.
//

import Foundation

class FileSystemRepository: FileFetchingRepositoryProtocol {
    private let resourceKeys: [URLResourceKey] = [.isDirectoryKey, .fileSizeKey, .creationDateKey, .contentModificationDateKey, .isHiddenKey]
    
    let fileManager = FileManager.default
    
    init() {
        
    }
    
    
    func retreiveAllItems(rootURL: URL) -> [FileItem] {
        do {
            let items = try fileManager.contentsOfDirectory(at: rootURL, includingPropertiesForKeys: resourceKeys)
            var fileItems: [FileItem] = []
            for item in items {
                let values =  try item.resourceValues(forKeys: Set(resourceKeys))
                fileItems.append(FileItem(url: item, name: item.lastPathComponent, isDirectory: values.isDirectory ?? false, isHidden: values.isHidden ?? false, fileSize: values.fileSize ?? 0, dateLastModified: values.contentModificationDate, dateCreated: values.creationDate))
            }
            return fileItems
        } catch {
            print(error)
            return []
        }
    }
    
    func retreiveSpecificItems(rootURL: URL, name: String) -> [FileItem] {
        return []
    }
    
    
}
